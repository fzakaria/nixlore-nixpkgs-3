From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-derivation: enable pie hardening with musl
Date: Wed, 07 Nov 2018 17:01:23 +0000
Message-ID: <49704.c436698094@nixpkgs.nixlore.dev>
In-Reply-To: <49704@nixpkgs.nixlore.dev>
References: <49704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49704#issuecomment-436698094
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49704&attempt_id=3ad52546-8078-4264-9166-9237ed5b243d)

Attempted: pkgsMusl.bash

Partial log (click to expand)
```
make[2]: Leaving directory '/build/build'
make[1]: *** [Makefile:21598: stage1-bubble] Error 2
make[1]: Leaving directory '/build/build'
make: *** [Makefile:22372: profiledbootstrap] Error 2
builder for '/nix/store/1757dkhp6j6j8mdp2z5qw9gda9nyzcxj-gcc-7.3.0.drv' failed with exit code 2
cannot build derivation '/nix/store/av8hqpi3za0svxcf2m7jaqc4nv0m0055-bootstrap-stage4-gcc-wrapper-7.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6fwfwlygcz0nb8bfdk1z849db5wac1lb-bootstrap-stage4-stdenv-linux.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2v57cyha2a6d94cis2np56r5ala5dvw6-autoconf-2.69.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mbs1zl34blnjkfbzx79yhdh0kzc97s2i-bash-4.4-p23.drv': 3 dependencies couldn't be built
error: build of '/nix/store/mbs1zl34blnjkfbzx79yhdh0kzc97s2i-bash-4.4-p23.drv' failed
```
