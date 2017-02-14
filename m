From: "jpierre03" <jpierre03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Opengrok package broken. Wrong hash
Date: Tue, 14 Feb 2017 09:29:22 +0000
Message-ID: <22779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22779
X-GitHub-Login: jpierre03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Opengrok package is broken on nixos-unstable.
In fact, project url has changed.

It moved from http://java.net/ to Github.

### Steps to reproduce

Install opengrok on nixos-unstable.

~~~
output path ‘/nix/store/ir3lsvgbzqsdms080l7hg59xrdfpvsfw-opengrok-0.12.1.tar.gz’ has sha256 hash ‘09zl0sbf3igx4mcy1xiy83j98mgb86nkvvlyp6cibav7inyyjgww’ when ‘0ihaqgf1z2gsjmy2q96m0s07dpnh92j3ss3myiqjdsh9957fwg79’ was expected
cannot build derivation ‘/nix/store/b6qsfxl8g8p18wrr4j4g7whm1g7nh9di-opengrok-0.12.1.drv’: 1 dependencies couldn't be built
~~~

## Technical details

* System: NixOS: 17.03.git.4450327 (Gorilla)
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: 17.03pre100896.4450327

On hydra, it fails since 2016-11-29  https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.opengrok.x86_64-linux/all?page=3

cc @lethalman

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22779
