From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update gambit and gerbil to new upstream releases
Date: Tue, 20 Nov 2018 00:23:05 +0000
Message-ID: <50741.rc234831127@nixpkgs.nixlore.dev>
In-Reply-To: <50741.patch.f87b172891aa@nixpkgs.nixlore.dev>
References: <50741@nixpkgs.nixlore.dev> <50741.patch.f87b172891aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50741#discussion_r234831127
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gerbil/build.nix b/pkgs/development/compilers/gerbil/build.nix
> @@ -1,20 +1,20 @@
> [...]
> +  inherit src;
>  
>    # Use makeStaticLibraries to enable creation of statically linked binaries
>    buildInputs_libraries = [ openssl zlib sqlite libxml2 libyaml mysql.connector-c lmdb leveldb postgresql ];
>    buildInputs_staticLibraries = map makeStaticLibraries buildInputs_libraries;
>  
> -  buildInputs = [ GAMBIT coreutils rsync bash ]
> +  buildInputs = [ gambit coreutils rsync bash ]

`coreutils` should be always there.
