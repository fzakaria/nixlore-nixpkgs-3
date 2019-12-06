From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeFontsCache: Fix cross-compilation, use nativeBuildInputs
Date: Fri, 06 Dec 2019 19:52:36 +0000
Message-ID: <73344.c562714596@nixpkgs.nixlore.dev>
In-Reply-To: <73344@nixpkgs.nixlore.dev>
References: <73344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73344#issuecomment-562714596
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, I'm still getting a non-native `fc-cache` binary in there:

```
building '/nix/store/a6pp3gz1fhbsahc30zgxhhx3mv7snwcf-fc-cache.drv'...
building '/nix/store/rsda56ilyx26aw9nm8if8asqxwh8l2d4-fc-cache.drv'...
/nix/store/vy4gjjx6dqb7mdq1ajpa86ls6mi7ilbk-stdenv-linux/setup: line 1282: /nix/store/57gyiixabb6j4rvhas815nx6vg9y9jg8-fontconfig-2.10.2-armv7l-unknown-linux-gnueabihf-bin/bin/fc-cache: cannot execute binary file: Exec format error
/nix/store/vy4gjjx6dqb7mdq1ajpa86ls6mi7ilbk-stdenv-linux/setup: line 1282: /nix/store/zwampf5q50p3p5hhx1f196ggimyhnzkp-fontconfig-2.12.6-armv7l-unknown-linux-gnueabihf-bin/bin/fc-cache: cannot execute binary file: Exec format error
builder for '/nix/store/a6pp3gz1fhbsahc30zgxhhx3mv7snwcf-fc-cache.drv' failed with exit code 126
builder for '/nix/store/rsda56ilyx26aw9nm8if8asqxwh8l2d4-fc-cache.drv' failed with exit code 126
cannot build derivation '/nix/store/000mcnczvsrsq9554x95alzfky05sn8n-fc-00-nixos-cache.conf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xbiml82zmz4c6ih8wahsgj55wq1fgw51-fc-00-nixos-cache.conf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xsv6dlgzq6lswszi4w5jdzidm6ynakn8-fontconfig-conf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/l1h0m0lm9i6553hzqfskh7zabk2qxrn7-fontconfig-etc.drv': 1 dependencies couldn't be built
```

That's on c33bd196a1d1f04e4c99476b24b67c1e4c146421, with
```
nixpkgs.localSystem = { system = "x86_64-linux"; };
nixpkgs.crossSystem = { system = "armv7l-linux"; };
```

cc @samueldr @grahamc
