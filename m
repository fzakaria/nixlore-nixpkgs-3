From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The state of Emacs
Date: Mon, 08 Oct 2018 13:15:42 +0000
Message-ID: <11503.c427828184@nixpkgs.nixlore.dev>
In-Reply-To: <11503@nixpkgs.nixlore.dev>
References: <11503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11503#issuecomment-427828184
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up installing these dependencies…
```nix
  environment.systemPackages = (
    with pkgs; [
      autoconf
      gcc
      libpng
      pcre2
      pkgconfig
      poppler
      poppler_gi
      stdenv
      zlib
    ]
  );
```
…and letting Emacs' pdf-tools auto-installation mechanic take care of it.
```emacs-lisp
  (use-package pdf-tools
    :straight t)

  (pdf-tools-install)

  (require 'let-alist)
  (require 'pdf-tools)
  (require 'pdf-occur)
  (require 'pdf-view)
  (require 'pdf-history)
  (require 'pdf-links)
  (require 'pdf-outline)
  (require 'pdf-annot)
  (require 'pdf-sync)
```
