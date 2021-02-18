From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: init at 1.5.13
Date: Thu, 18 Feb 2021 11:21:55 +0000
Message-ID: <83434.c781274576@nixpkgs.nixlore.dev>
In-Reply-To: <83434@nixpkgs.nixlore.dev>
References: <83434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83434#issuecomment-781274576
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 83434` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- cryptomator

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

cryptomator:

An avoidable string conversion got detected: `    rev = "${version}";
    rev = "${version}";`
Please do not convert variables to a string without modifying them but use them directly instead.

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/security/cryptomator/default.nix:91:5:
```
   |
91 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/tools/security/cryptomator/default.nix:56:3:
```
   |
56 |   buildPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/security/cryptomator/default.nix:61:3:
```
   |
61 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
Unused argument: `fetchurl`.
Near pkgs/tools/security/cryptomator/default.nix:1:16:
```
  |
1 | { lib, stdenv, fetchurl, fetchFromGitHub
  |                ^
```
Unused argument: `makeDesktopItem`.
Near pkgs/tools/security/cryptomator/default.nix:3:3:
```
  |
3 | , makeDesktopItem
  |   ^
```
