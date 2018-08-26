From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navit: add supports, xkdb, and many fixes
Date: Sun, 26 Aug 2018 18:47:28 +0000
Message-ID: <45657.rc212835344@nixpkgs.nixlore.dev>
In-Reply-To: <45657.patch.866f9bb578d4@nixpkgs.nixlore.dev>
References: <45657@nixpkgs.nixlore.dev> <45657.patch.866f9bb578d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45657#discussion_r212835344
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/navit/default.nix b/pkgs/applications/misc/navit/default.nix
> @@ -21,34 +31,54 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> -  #hardeningDisable = [ "format" ];
> -  NIX_CFLAGS_COMPILE = [ "-I${SDL.dev}/include/SDL" ];
> +  patches = [ ./CMakeLists.txt.patch ];
> +  hardeningDisable = [ "format" ];
> +
> +  NIX_CFLAGS_COMPILE = [ ]

Why the empty list?
