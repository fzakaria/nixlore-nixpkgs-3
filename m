From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld.gold crashes or produces invalid executables when Musl is used as a libc
Date: Thu, 25 Oct 2018 13:25:47 +0000
Message-ID: <49071.c433049771@nixpkgs.nixlore.dev>
In-Reply-To: <49071@nixpkgs.nixlore.dev>
References: <49071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49071#issuecomment-433049771
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW it seems to work with clang, which is curious:
```
NIX_PATH=nixpkgs=channel:nixos-unstable nix-build -E 'with (import <nixpkgs> {}).pkgsMusl; (pkgs.hello.override { inherit (llvmPackages_6) stdenv; }).overrideAttrs (o:{ CFLAGS="-fuse-ld=gold"; NIX_DEBUG=1;})'
```
As for using gold, may want to try something like: https://github.com/NixOS/nixpkgs/pull/33580/commits/37b2f5960c8863adc5806a840e00090e993145e8

Or otherwise ensuring our wrappers always know what linker to invoke. I don't think this is the problem, but something to consider for future gold usage once this is resolved :).
