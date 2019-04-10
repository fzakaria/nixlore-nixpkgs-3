From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Emacs packages update: 2019-04-08
Date: Wed, 10 Apr 2019 00:28:03 +0000
Message-ID: <59153.rc273752447@nixpkgs.nixlore.dev>
In-Reply-To: <59153.rc272958787@nixpkgs.nixlore.dev>
References: <59153@nixpkgs.nixlore.dev> <59153.rc272958787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59153#discussion_r273752447
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs-modes/melpa-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
> @@ -133,11 +133,7 @@ self:
> [...]
>  
>        magit =
> -        (super.magit.override {
> -          # version of magit-popup needs to match magit
> -          # https://github.com/magit/magit/issues/3286
> -          inherit (self.melpaPackages) magit-popup;
> -        }).overrideAttrs (attrs: {
> +        super.magit.overrideAttrs (attrs: {

Hm, can't reproduce it with a clean config
```
#!/bin/sh

nix-shell --pure -p git "
  with import ./. { config = { }; };
  emacsWithPackages (epkgs: [ epkgs.magit ])
" --run "HOME=/tmp emacs"
```
so it's probably fine. I'll check back, if it's something we can fix ...
