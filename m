From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling haskell executables for Android
Date: Fri, 09 Dec 2022 14:03:29 +0000
Message-ID: <56493.c1344347025@nixpkgs.nixlore.dev>
In-Reply-To: <56493@nixpkgs.nixlore.dev>
References: <56493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56493#issuecomment-1344347025
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now broken even earlier because aarch64-android-prebuilt has an infinite recursion somewhere in stdenv (maybe):

```
nix-repl> inputs.nixpkgs.legacyPackages.x86_64-linux.pkgsCross.aarch64-android-prebuilt.haskell.packages.ghc8107.SDL
error: infinite recursion encountered

       at /nix/store/jwk9dm1kwaplwac6smjl9dx145yrm744-source/pkgs/stdenv/generic/default.nix:133:14:

          132|
          133|       inherit initialPath shell
             |              ^
          134|         defaultNativeBuildInputs defaultBuildInputs;
```
