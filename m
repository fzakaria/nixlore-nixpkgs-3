From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zathura: make compatible with darwin
Date: Thu, 15 Feb 2018 00:18:44 +0000
Message-ID: <34973.rc168352276@nixpkgs.nixlore.dev>
In-Reply-To: <34973.patch.c0fcdb5484a3@nixpkgs.nixlore.dev>
References: <34973@nixpkgs.nixlore.dev> <34973.patch.c0fcdb5484a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34973#discussion_r168352276
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zathura/djvu/default.nix b/pkgs/applications/misc/zathura/djvu/default.nix
> @@ -13,6 +13,13 @@ stdenv.mkDerivation rec {
>  
>    patches = [ ./gtkflags.patch ];
>  
> +  patchPhase = stdenv.lib.optionalString stdenv.isDarwin ''

Is the patchPhase override here intentional? This disables the gtkflags.patch, either way it's better to make that explicit and use `prePatch`/`postPatch` for extra substitutions like this.
