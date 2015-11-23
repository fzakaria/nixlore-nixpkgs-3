From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdf-tools: init at v0.70
Date: Mon, 23 Nov 2015 10:09:14 +0000
Message-ID: <11220.c158894920@nixpkgs.nixlore.dev>
In-Reply-To: <11220@nixpkgs.nixlore.dev>
References: <11220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11220#issuecomment-158894920
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/cc @oxij I can't build that locally:

```
mkdir -p 'pdf-tools-0.70'
cp lisp/*.el README server/epdfinfo 'pdf-tools-0.70'
echo '(define-package "pdf-tools" "0.70" "Support library for PDF documents." (quote ((emacs "24.3") (let-alist "1.0.1"))) :keywords (quote ("files" "multimedia")))' > 'pdf-tools-0.70/pdf-tools-pkg.el'
tar cf 'pdf-tools-0.70.tar' 'pdf-tools-0.70'

;;; pdf-tools

Single file epdfinfo does not match package name pdf-tools
note: keeping build directory ‘/tmp/nix-build-emacs-pdf-tools-v0.70.drv-2’
builder for ‘/nix/store/a9cczp4zl6d3b5iqd1lizc612k98kizq-emacs-pdf-tools-v0.70.drv’ failed with exit code 255
error: build of ‘/nix/store/a9cczp4zl6d3b5iqd1lizc612k98kizq-emacs-pdf-tools-v0.70.drv’ failed
```
