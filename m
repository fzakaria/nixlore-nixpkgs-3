From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/60] glibc: 2.27 -> 2.30 WIP
Date: Tue, 13 Aug 2019 07:38:38 +0000
Message-ID: <66528.rc313256742@nixpkgs.nixlore.dev>
In-Reply-To: <66528.patch.2d5ed2b4b07b@nixpkgs.nixlore.dev>
References: <66528@nixpkgs.nixlore.dev> <66528.patch.2d5ed2b4b07b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66528#discussion_r313256742
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
> @@ -138,7 +139,7 @@ stdenv.mkDerivation ({
>  
>    depsBuildBuild = [ buildPackages.stdenv.cc ];
>    nativeBuildInputs = [ bison ];
> -  buildInputs = [ linuxHeaders ] ++ lib.optionals withGd [ gd libpng ];
> +  buildInputs = [ linuxHeaders python3 ] ++ lib.optionals withGd [ gd libpng ];

Is the interpreter used during the build? If so, you want to move it to `nativeBuildInputs` instead.
