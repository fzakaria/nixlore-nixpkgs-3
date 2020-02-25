From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update Gambit and Gerbil, fix #78921
Date: Tue, 25 Feb 2020 02:06:29 +0000
Message-ID: <80224.rc383620947@nixpkgs.nixlore.dev>
In-Reply-To: <80224.patch.0d422d500766@nixpkgs.nixlore.dev>
References: <80224@nixpkgs.nixlore.dev> <80224.patch.0d422d500766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80224#discussion_r383620947
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gambit/build.nix b/pkgs/development/compilers/gambit/build.nix
> @@ -38,6 +38,10 @@ stdenv.mkDerivation rec {
>        #--enable-inline-jumps
>        #--enable-char-size=1" ; default is 4
>      )
> +    export CC=${gcc}/bin/gcc CXX=${gcc}/bin/g++ \

MacOS's stdenv uses clang by default.  Depending on `gcc` means that using gambit might need to build all of gcc.

`$CC` should already be set, although without a full path, meaning you should be able to say `export CC="$(command -v $CC)" CXX="$(command -v $CXX)" ...` and so forth, and not depend on gcc.  I did something like this for plan9port
[here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/system/plan9port/builder.sh#L18).

This way, the reference to gcc can be removed.
