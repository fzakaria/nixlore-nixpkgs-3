From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Emacs packages update: 2019-04-08
Date: Wed, 10 Apr 2019 00:07:17 +0000
Message-ID: <59153.rc273749239@nixpkgs.nixlore.dev>
In-Reply-To: <59153.rc272958787@nixpkgs.nixlore.dev>
References: <59153@nixpkgs.nixlore.dev> <59153.rc272958787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59153#discussion_r273749239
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

Regular emacsPackages then, sorry.

Here is a [before](https://github.com/bendlas/nixos-config/blob/e8b9d435bda3d95110df14f93498a2c9c92ba47f/emacs.nix) and [after](https://github.com/bendlas/nixos-config/blob/e2032ec30b6e23300837c3ace04882f53f80a3dd/emacs.nix) of my emacs config.

Without `magit-popup`, it fails. I'm on `magit-20190405.1004`
