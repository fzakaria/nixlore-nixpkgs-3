From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update Gambit and Gerbil, fix #78921
Date: Tue, 25 Feb 2020 20:16:09 +0000
Message-ID: <80224.rc384102284@nixpkgs.nixlore.dev>
In-Reply-To: <80224.rc383620947@nixpkgs.nixlore.dev>
References: <80224@nixpkgs.nixlore.dev> <80224.rc383620947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80224#discussion_r384102284
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gambit/build.nix b/pkgs/development/compilers/gambit/build.nix
> @@ -38,6 +38,10 @@ stdenv.mkDerivation rec {
>        #--enable-inline-jumps
>        #--enable-char-size=1" ; default is 4
>      )
> +    export CC=${gcc}/bin/gcc CXX=${gcc}/bin/g++ \

Quoting a message by Marc Feeley on the gambit-list from 2018-05-05 (not the latest, but AFAIK, things haven't changed dramatically since then):
```
GCC is still the best choice when compiling Gambit.

When configured with the usual

  ./configure --enable-single-host

the build time of a “make -j8” on my 4 core laptop is over 10x slower when using CLANG.  As for speed of the generated code, CLANG produces code that is about 3x slower than GCC.

Here are the raw results, in seconds:

                    make -j8     test4
 GCC 8.1.0           39.566      1.167
 CLANG 802.0.38     426.371      4.229

When configured with

  ./configure --enable-single-host --enable-c-opt

which uses -O2 rather than the default -O1, the results are also favourable for GCC.  However the build times are closer and, interestingly, both compilers generate slightly slower code with -O2:

                    make -j8     test4
 GCC 8.1.0          193.560      1.218
 CLANG 802.0.38     229.945      4.410
```
