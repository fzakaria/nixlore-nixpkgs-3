From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: Fix build with pkgsMusl.
Date: Thu, 16 May 2019 00:39:00 +0000
Message-ID: <61574.rc284502625@nixpkgs.nixlore.dev>
In-Reply-To: <61574.patch.bb04ef538ba2@nixpkgs.nixlore.dev>
References: <61574@nixpkgs.nixlore.dev> <61574.patch.bb04ef538ba2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61574#discussion_r284502625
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

Will the autofoo dependencies go away after the next release? IMHO add a comment here if so.
