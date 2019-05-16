From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: Fix build with pkgsMusl.
Date: Thu, 16 May 2019 03:36:38 +0000
Message-ID: <61574.rc284528384@nixpkgs.nixlore.dev>
In-Reply-To: <61574.rc284502625@nixpkgs.nixlore.dev>
References: <61574@nixpkgs.nixlore.dev> <61574.rc284502625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61574#discussion_r284528384
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/audit/default.nix b/pkgs/os-specific/linux/audit/default.nix
> @@ -15,7 +17,7 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "bin" "dev" "out" "man" ];
>  
> -  depsBuildBuild = [ buildPackages.stdenv.cc ];
> +  depsBuildBuild = [ buildPackages.stdenv.cc autoconf automake libtool ];

That should not be the case. If it is the case, then upstream might be generating `configure` etc using weird versions of the autotools.

Whether or not every package should depend on autofoo to allow swapping `src` seems like a higher-level question than this package.
