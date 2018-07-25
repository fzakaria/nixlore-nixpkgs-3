From: "dingxiangfei2009" <dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: Get rid off `crossAttrs`, and `makeStdenvCross`
Date: Wed, 25 Jul 2018 11:18:58 +0000
Message-ID: <44068.c407720563@nixpkgs.nixlore.dev>
In-Reply-To: <44068@nixpkgs.nixlore.dev>
References: <44068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44068#issuecomment-407720563
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 Cross compilation fails on this nix-build command on `master` branch.
```
nix-build -A hello --arg crossSystem '(import <nixpkgs> {}).lib.systems.examples.musl64'
```
On NixOS 18.03 x86_64 system, this produces the following error message:
```
building '/nix/store/xmyzfpqgarfv57lmzj6msc5jhj9k8jkr-stdenv-linux.drv'...
output '/nix/store/zsikvf1x93awxyjmcd4bmad19crfwhrc-stdenv-linux' is not allowed to refer to the following paths:
      /nix/store/mcd0fhq24c634znlryhqwk3qd7f6ijy1-gnu-config-2016-12-31
cannot build derivation '/nix/store/nsnai7yxgdy8b5va4rczs19gahirl49p-linux-headers-4.15-x86_64-unknown-linux-musl.drv': 1 dependencies couldn't be built
```
Other platforms do not work as well.
