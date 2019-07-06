From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: armv7l images are unable to run nixos-rebuild, nix, etc.
Date: Sat, 06 Jul 2019 10:49:11 +0000
Message-ID: <51798.c508916393@nixpkgs.nixlore.dev>
In-Reply-To: <51798@nixpkgs.nixlore.dev>
References: <51798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51798#issuecomment-508916393
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just encountered this issue, except on armv6l, not armv7l, so I wasn't able to avoid it by using @qolii 's image.
However, I thought I would point out that if you have another suitable build host with nix installed, you can use it to cross-compile a newer version of nix. For `armv6l`:
```
nix build nixpkgs.pkgsCross.raspberryPi.nix
```
or for `armv7l`:
```
nix build nixpkgs.pkgsCross.armv7l-hf-multiplatform.nix
```
You can then use `nix-copy-closure` or `nix-store --export` and `nix-store --import` to copy the required derivations onto the arm device. (At the moment, you get a few hundred MB of debug and host libs in your closure, but it's not really a problem in this instance)
This should be less involved and considerably faster (on my build host, the cross toolchain was actually fetched from cache.nixos.org, saving a lot of time) than the manual steps detailed by @endgame.
