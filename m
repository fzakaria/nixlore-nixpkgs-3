From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lvm2: disable parallel building
Date: Mon, 24 Dec 2018 20:11:12 +0000
Message-ID: <52597.rc243856182@nixpkgs.nixlore.dev>
In-Reply-To: <52597.rc243854306@nixpkgs.nixlore.dev>
References: <52597@nixpkgs.nixlore.dev> <52597.rc243854306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52597#discussion_r243856182
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lvm2/default.nix b/pkgs/os-specific/linux/lvm2/default.nix
> @@ -40,7 +40,8 @@ stdenv.mkDerivation {
>        sed -i /DEFAULT_PROFILE_DIR/d conf/Makefile.in
>      '';
>  
> -  enableParallelBuilding = true;
> +  # Dependency issues on armv7l

Done
