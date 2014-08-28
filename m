From: "monocell" <monocell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] updated wkhtmltopdf and use patched qt
Date: Thu, 28 Aug 2014 22:11:56 +0000
Message-ID: <3841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3841
X-GitHub-Login: monocell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wkhtmltopdf was very old. Also, compiling against stock version of qt4
disables a lot of features:
- Running without an X11 server
- Printing more then one HTML document into a PDF file
- Adding a document outline to the PDF file
- Adding headers and footers to the PDF file
- Generating a table of contents
- Adding links in the generated PDF file
- Printing using the screen media-type
- Disabling the smart shrink feature of webkit

I haven't set the meta.platform right now. What is nixpkgs policy there? It would
be convenient to have binaries since the build takes a long time because of qt
but it might not be a very popular package.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3841
base-commit: 844fd2553efb791197ca0cb9078cbcc4f441919f
