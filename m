From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling haskell executables for Android
Date: Fri, 09 Dec 2022 14:04:04 +0000
Message-ID: <56493.c1344347772@nixpkgs.nixlore.dev>
In-Reply-To: <56493@nixpkgs.nixlore.dev>
References: <56493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56493#issuecomment-1344347772
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And in the non-prebuilt:

```
nix-repl> inputs.nixpkgs.legacyPackages.x86_64-linux.pkgsCross.aarch64-android.haskell.packages.ghc8107.SDL
error: attribute 'targetPrefix' missing

       at /nix/store/jwk9dm1kwaplwac6smjl9dx145yrm744-source/pkgs/development/compilers/ghc/8.10.7.nix:256:46:

          255|     export READELF="${targetCC.bintools.bintools}/bin/${targetCC.bintools.targetPrefix}readelf"
          256|     export STRIP="${bintoolsFor.strip}/bin/${bintoolsFor.strip.targetPrefix}strip"
             |                                              ^
          257|   '' + lib.optionalString (stdenv.targetPlatform.linker == "cctools") ''
```
