From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Emacs packages update: 2019-04-08
Date: Tue, 09 Apr 2019 23:07:38 +0000
Message-ID: <59153.rc273738049@nixpkgs.nixlore.dev>
In-Reply-To: <59153.rc272958787@nixpkgs.nixlore.dev>
References: <59153@nixpkgs.nixlore.dev> <59153.rc272958787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59153#discussion_r273738049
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

Could you clarify?

1. There is no magit in elpaPackages.
2. The one in melpaStablePackages still has this work-around applied.
3. The one in melpaPackages is running fine for me. (If I revert this diff, I get an evaluation error.)
I left a comment above—magit no longer uses magit-popup, so it must not be passed in here.
