From: "Geod24" <Geod24@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmd: 2.085.1 -> 2.091.1
Date: Tue, 21 Apr 2020 07:14:27 +0000
Message-ID: <82694.rc411930737@nixpkgs.nixlore.dev>
In-Reply-To: <82694.patch.e0777cba1913@nixpkgs.nixlore.dev>
References: <82694@nixpkgs.nixlore.dev> <82694.patch.e0777cba1913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82694#discussion_r411930737
X-GitHub-Login: Geod24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/default.nix b/pkgs/development/compilers/dmd/default.nix
> @@ -103,7 +108,7 @@ stdenv.mkDerivation rec {
>  
>    checkPhase = ''
>      cd dmd
> -    make -j$NIX_BUILD_CORES -C test -f Makefile PIC=1 CC=$CXX DMD=${pathToDmd} BUILD=release SHELL=$SHELL
> +    make -j$NIX_BUILD_CORES -C test -f Makefile PIC=1 DMD=${pathToDmd} BUILD=release SHELL=$SHELL

```suggestion
    make -j$NIX_BUILD_CORES -C test -f Makefile PIC=1 HOST_CXX=${CXX} DMD=${pathToDmd} BUILD=release SHELL=$SHELL
```

IIUC
