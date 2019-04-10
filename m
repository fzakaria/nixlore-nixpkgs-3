From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Emacs packages update: 2019-04-08
Date: Wed, 10 Apr 2019 22:54:13 +0000
Message-ID: <59153.rc274197277@nixpkgs.nixlore.dev>
In-Reply-To: <59153.rc272958787@nixpkgs.nixlore.dev>
References: <59153@nixpkgs.nixlore.dev> <59153.rc272958787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59153#discussion_r274197277
X-GitHub-Login: rasendubi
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

I believe this is an upstream issue.

magithub neither declares `magit-popup` as a dependency nor `(require 'magit-popup)` directly but rather relies on magit to do this.
And magit dropped `magit-popup` from dependencies now.

You might be able to reproduce the issue without Nix infrastructure using package.el: install magit and magithub (magit-popup won't be installed and you'll get the same issue).

If you need a workaround, simply pulling `magit-popup` into scope seems to fix the issue for me.
i.e., the following works fine:
```sh
nix-shell --pure -p git "
  with import ./. { config = { }; };
  emacsWithPackages (epkgs: [ epkgs.magithub epkgs.magit-popup ])
" --run "HOME=/tmp emacs"
```
