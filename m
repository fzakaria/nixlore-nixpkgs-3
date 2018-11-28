From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove reference to unpackaged GHC version
Date: Wed, 28 Nov 2018 02:21:53 +0000
Message-ID: <51050.c442293992@nixpkgs.nixlore.dev>
In-Reply-To: <51050@nixpkgs.nixlore.dev>
References: <51050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51050#issuecomment-442293992
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be losely related I tried cherrypicking on nixos-unstable and then master but `nix-shell -p haskellPackages.stack` still fails with
```
error: while evaluating the attribute 'LD_LIBRARY_PATH' of the derivation 'myEnv' at /home/teto/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:180:11:
while evaluating 'makeSearchPathOutput' at /home/teto/nixpkgs/lib/strings.nix:142:5, called from (string):1:91:
while evaluating 'makeSearchPath' at /home/teto/nixpkgs/lib/strings.nix:122:5, called from /home/teto/nixpkgs/lib/strings.nix:142:11:
while evaluating anonymous function at /home/teto/nixpkgs/lib/strings.nix:123:77, called from undefined position:
while evaluating 'getOutput' at /home/teto/nixpkgs/lib/attrsets.nix:455:23, called from undefined position:
while evaluating the attribute 'compiler.ghc802' at /home/teto/nixpkgs/pkgs/top-level/haskell-packages.nix:43:3:
attribute 'ghc802' missing, at (string):1:43
```
When doing a strace:
```
4645  lstat("/home/teto/website", {st_mode=S_IFDIR|0755, st_size=4096, ...}) = 0
4645  lstat("/home/teto/website/with (import <nixpkgs> {}); let inputs = [haskell.compiler.ghc802 git gcc gmp]; libPath = lib.makeLibraryPath inputs; stackExtraArgs = lib.concatMap (pkg: [ ''--extra-lib-dirs=${lib.getLib pkg}", 0x7ffe5f5cd230) = -1 ENOENT (No such file or directory)
4645  getcwd("/home/teto/website", 4096) = 23
```
I can't find the reference to `haskell.compiler.ghc802` anywhere in nixpkgs, my overlay or my file. Looks like it's some code in stack ? any idea how I can work around it ?
