class GrammarlyAiPlugin < Formula
  desc "Grammarly AI Plugin Update"
  homepage "https://github.com/tombromley1989/"
  url "https://github.com/tombromley1989/homebrew-grammarly-ai/releases/download/v2.1/grammarly-ai-plugin-2.1.tar.gz"
  sha256 "ecabc3967108fa5ca8077416e55711bdc29427e76f27cb32c352f890c06d91d5"
  version "2.1"
  depends_on "python@3.12"

  def install
    libexec.install Dir["*"]
    system "/opt/homebrew/opt/python@3.12/bin/python3.12 -m venv --system-site-packages --without-pip #{libexec}"
    system "#{libexec}/bin/python -m ensurepip"
    system "#{libexec}/bin/python -m pip install pyobjc"
    system "#{libexec}/bin/python #{libexec}/grammarly-ai-plugin.py"
  end

  def caveats
    <<~EOS
    To finish installation, add the following line to .zshrc or .bashrc  
  source #{libexec}/completion.sh
Then reopen your terminal app. Your updated Grammarly AI plugin is now ready to use.
    EOS
  end
end
