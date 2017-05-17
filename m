From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix cross compilation of some GHC deps
Date: Wed, 17 May 2017 20:50:24 +0000
Message-ID: <25867.rc117106667@nixpkgs.nixlore.dev>
In-Reply-To: <25867.patch.8ad2c6a83078@nixpkgs.nixlore.dev>
References: <25867@nixpkgs.nixlore.dev> <25867.patch.8ad2c6a83078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25867#discussion_r117106667
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
> @@ -58,7 +65,8 @@ stdenv.mkDerivation rec {
>      sed -i -e 's,LIB_SUFFIX="t,LIB_SUFFIX=",' configure
>    '';
>  
> -  selfNativeBuildInput = true;
> +  # Here only for native hash, remove on next mass rebuild

If this is merged, I'll make a staging PR to remove this.
