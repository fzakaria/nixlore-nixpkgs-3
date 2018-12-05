From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: makeFontsCache & makeFontsConf don't cross compile
Date: Wed, 05 Dec 2018 11:46:15 +0000
Message-ID: <51563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51563
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Hello, I get the error below, any ideas?

```
  9977 building '/nix/store/8rq2d1a55w90zc3616zan5zf3x50jnji-fc-cache-armv7l-unknown-linux-gnueabihf.drv'...
  9978 /nix/store/hl22ci63dfpwiycbslnv6qwsc8q1bqmn-stdenv-linux/setup: line 1288: fc-cache: command not found
  9979 builder for '/nix/store/8rq2d1a55w90zc3616zan5zf3x50jnji-fc-cache-armv7l-unknown-linux-gnueabihf.drv' failed with exit code 127
  9980 cannot build derivation '/nix/store/m3hdbl34dvk6q1ibp6256npxk9qkb909-fc-00-nixos-cache.conf-armv7l-unknown-linux-gnueabihf.drv': 1 dependencies couldn't be built
  9981 building '/nix/store/fg3zjdy6vlz9cfxfc5gh8hgjzp1ci4gc-fc-cache-armv7l-unknown-linux-gnueabihf.drv'...
  9982 /nix/store/hl22ci63dfpwiycbslnv6qwsc8q1bqmn-stdenv-linux/setup: line 1288: fc-cache: command not found
  9983 builder for '/nix/store/fg3zjdy6vlz9cfxfc5gh8hgjzp1ci4gc-fc-cache-armv7l-unknown-linux-gnueabihf.drv' failed with exit code 127
  9984 cannot build derivation '/nix/store/9n45zcc64hdz5bxikkigphbc23nrx218-fc-00-nixos-cache.conf-armv7l-unknown-linux-gnueabihf.drv': 1 dependencies couldn't be built
  9985 building '/nix/store/mawaqhcsd7p351c87z6gsi35cvy8qk0i-fonts.conf-armv7l-unknown-linux-gnueabihf.drv'...
  9986 /build/.attr-0: line 1: xsltproc: command not found
  9987 builder for '/nix/store/mawaqhcsd7p351c87z6gsi35cvy8qk0i-fonts.conf-armv7l-unknown-linux-gnueabihf.drv' failed with exit code 127
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51563
