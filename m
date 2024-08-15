From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use avr-gcc
Date: Thu, 15 Aug 2024 16:58:49 +0000
Message-ID: <48205.c2291720153@nixpkgs.nixlore.dev>
In-Reply-To: <48205@nixpkgs.nixlore.dev>
References: <48205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48205#issuecomment-2291720153
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix shell ".#pkgsCross.avr.stdenv.cc" --command avr-gcc -mmcu=atmega8 main.c` works

because there's already this https://github.com/NixOS/nixpkgs/blob/83132a9a1bcddcb19d98c2fdb6f5912f77f73b00/pkgs/build-support/cc-wrapper/default.nix#L680-L683

There was also this which tried to simplify it to use `/avr/lib` [commit](https://github.com/NixOS/nixpkgs/commit/b2844f89d10d4a2665aed231144950c354f275a6) [PR](https://github.com/NixOS/nixpkgs/pull/220442) but was [reverted](https://github.com/nixos/nixpkgs/commit/6ff5b79096c0f8a724f39a646ff64f7f3c0ce365) [PR](https://github.com/NixOS/nixpkgs/pull/295954)


@rwese Your issue is a [darwin issue](https://github.com/NixOS/nixpkgs/issues/270986), a fix for only one package can be found in https://github.com/NixOS/nixpkgs/pull/273047

> still an issue (fails when trying `-mmcu=attiny2313a`), the -B fix still works

@chfour https://github.com/NixOS/nixpkgs/pull/220442 this fixed it but was [reverted](https://github.com/NixOS/nixpkgs/pull/295954)
