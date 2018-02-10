From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python: housekeeping
Date: Sat, 10 Feb 2018 11:40:40 +0000
Message-ID: <34807.c364645735@nixpkgs.nixlore.dev>
In-Reply-To: <34807@nixpkgs.nixlore.dev>
References: <34807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34807#issuecomment-364645735
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix why-depends` considers store paths. For build dependencies you need to use the `.drv` files as produced by `nix-instantiate`, however, that does not yet seem to be supported.

The old-fashioned way:
```
nix-store -qR $(nix-instantiate -A python3.pkgs.aiohttp) | grep fortran
```
