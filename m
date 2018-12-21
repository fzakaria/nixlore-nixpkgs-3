From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pdfjs doesn't work in qutebrowser
Date: Fri, 21 Dec 2018 13:30:27 +0000
Message-ID: <52615.c449388953@nixpkgs.nixlore.dev>
In-Reply-To: <52615@nixpkgs.nixlore.dev>
References: <52615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52615#issuecomment-449388953
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for investigating, this bugged me for quite a while.

With #52623 I still can't view PDFs in qutebrowser, but at least it is mentioned in `:version`:
```
...
pdf.js: 1.10.100 (/nix/store/y9g1nxinxlmwckaicm4vh2wi1qmmyk3l-pdfjs-1.10.100/build/pdf.js)
...
```

When enabling pdf.js support in the browser with `:set content.pdfjs true`, I get the warning `The content.pdfjs setting is not available with the QtWebEngine backend!`.

When starting qutebrowser with `--backend webkit` and `content.pdfjs` enabled, I can open PDF files, but it is shown totally broken (no CSS).
