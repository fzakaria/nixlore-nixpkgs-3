From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] gcc: put target-specific libs in lib output
Date: Fri, 19 Apr 2019 18:25:25 +0000
Message-ID: <58606.c484978548@nixpkgs.nixlore.dev>
In-Reply-To: <58606@nixpkgs.nixlore.dev>
References: <58606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58606#issuecomment-484978548
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@delroth @Mic92 there's some stripping hacks:
```
$ git grep 'dontStrip.*stdenv.*;'
pkgs/development/libraries/boehm-gc/7.6.6.nix:  dontStrip = stdenv.hostPlatform != stdenv.buildPlatform;
pkgs/development/libraries/boehm-gc/default.nix:  dontStrip = stdenv.hostPlatform != stdenv.buildPlatform;
pkgs/development/libraries/libffi/default.nix:  dontStrip = stdenv.hostPlatform != stdenv.buildPlatform; # Don't run the native `strip' when cross-compiling.
pkgs/development/libraries/libpcap/default.nix:  dontStrip = stdenv.hostPlatform != stdenv.buildPlatform;
pkgs/development/libraries/librsync/0.9.nix:  dontStrip = stdenv.hostPlatform != stdenv.buildPlatform;
pkgs/development/libraries/librsync/default.nix:  dontStrip = stdenv.hostPlatform != stdenv.buildPlatform;
pkgs/development/libraries/qt-4.x/4.8/default.nix:  dontStrip = stdenv.hostPlatform != stdenv.buildPlatform;
pkgs/development/libraries/readline/6.3.nix:  dontStrip = stdenv.hostPlatform != stdenv.buildPlatform;
pkgs/development/libraries/readline/7.0.nix:  dontStrip = stdenv.hostPlatform != stdenv.buildPlatform;
pkgs/development/libraries/readline/8.0.nix:  dontStrip = stdenv.hostPlatform != stdenv.buildPlatform;
pkgs/development/libraries/zlib/default.nix:  dontStrip = stdenv.hostPlatform != stdenv.buildPlatform && static;
pkgs/development/tools/misc/libtool/libtool2.nix:  dontStrip = stdenv.hostPlatform != stdenv.buildPlatform;
pkgs/os-specific/linux/uclibc/default.nix:  dontStrip = stdenv.hostPlatform != stdenv.buildPlatform;
```
maybe some of these aren't needed anymore?
