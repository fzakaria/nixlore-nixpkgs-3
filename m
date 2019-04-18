From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] gcc: put target-specific libs in lib output
Date: Thu, 18 Apr 2019 17:46:19 +0000
Message-ID: <58606.c484610434@nixpkgs.nixlore.dev>
In-Reply-To: <58606@nixpkgs.nixlore.dev>
References: <58606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58606#issuecomment-484610434
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks @delroth that worked! here's the new (much shorter) output:
```
$ nix build -f . pkgsCross.armv7l-hf-multiplatform.gmp
$ nix-store -q --tree result
/nix/store/g1wwacnii5kvk3qkbyrifjaniw92x20x-gmp-6.1.2-armv7l-unknown-linux-gnueabihf
+---/nix/store/zbq5p04sgacl2pw0fjh0djywg963abwa-glibc-2.27-armv7l-unknown-linux-gnueabihf
|   +---/nix/store/zbq5p04sgacl2pw0fjh0djywg963abwa-glibc-2.27-armv7l-unknown-linux-gnueabihf [...]
+---/nix/store/6irc9n6p6h1sq62w7ynqjaxvaq6v0jnw-armv7l-unknown-linux-gnueabihf-stage-final-gcc-debug-7.4.0-lib
|   +---/nix/store/zbq5p04sgacl2pw0fjh0djywg963abwa-glibc-2.27-armv7l-unknown-linux-gnueabihf [...]
|   +---/nix/store/brdwp12a7v3r87v8yighnm06z1rkghzg-glibc-2.27-armv7l-unknown-linux-gnueabihf-dev
|   |   +---/nix/store/zbq5p04sgacl2pw0fjh0djywg963abwa-glibc-2.27-armv7l-unknown-linux-gnueabihf [...]
|   |   +---/nix/store/pzq03i467m0p14xyj4rmhwi3pxynah07-glibc-2.27-armv7l-unknown-linux-gnueabihf-bin
|   |   |   +---/nix/store/zbq5p04sgacl2pw0fjh0djywg963abwa-glibc-2.27-armv7l-unknown-linux-gnueabihf [...]
|   |   +---/nix/store/rbxk8gzdcci6rq4hnr3i6yj9mbck6l4p-linux-headers-4.19.16
|   +---/nix/store/6irc9n6p6h1sq62w7ynqjaxvaq6v0jnw-armv7l-unknown-linux-gnueabihf-stage-final-gcc-debug-7.4.0-lib [...]
+---/nix/store/g1wwacnii5kvk3qkbyrifjaniw92x20x-gmp-6.1.2-armv7l-unknown-linux-gnueabihf [...]
```
