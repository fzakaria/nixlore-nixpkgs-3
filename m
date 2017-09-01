From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: maintainers/scripts/update.nix for maintainers fails
Date: Fri, 01 Sep 2017 23:05:28 +0000
Message-ID: <28876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28876
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
$ nix-shell maintainers/scripts/update.nix --argstr maintainer garbas --show-trace 
error: while evaluating the attribute ‘shellHook’ of the derivation ‘nixpkgs-update-script’ at /media/OldRoot/home/jtojnar/projects/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:85:11:
while evaluating anonymous function at /media/OldRoot/home/jtojnar/projects/nixpkgs/maintainers/scripts/update.nix:116:50, called from undefined position:
while evaluating the attribute ‘name’ at /media/OldRoot/home/jtojnar/projects/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:85:11:
while evaluating the attribute ‘grsecurity_testing’ at /media/OldRoot/home/jtojnar/projects/nixpkgs/pkgs/os-specific/linux/kernel/patches.nix:54:3:
Upstream has ceased free support for grsecurity/PaX.

See https://grsecurity.net/passing_the_baton.php
and https://grsecurity.net/passing_the_baton_faq.php
for more information.
```

When trying to update a single package, it fails for a different reason: #28875

When I remove the grsec packages, it fails yet for another one: #28878

## Technical details

* System: NixOS 18.03.git.7913ba8
* Nix version: 1.11.14
* Nixpkgs version: 86e6e8016d0f9280167745c19d394311be0f9002
* Sandboxing enabled: yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28876
