From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: maintainers/scripts/update.nix for packages does not work
Date: Fri, 01 Sep 2017 22:53:12 +0000
Message-ID: <28875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28875
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
$ nix-shell maintainers/scripts/update.nix --argstr package firefox-devedition-bin --show-trace 
error: while evaluating the attribute ‘shellHook’ of the derivation ‘nixpkgs-update-script’ at /media/OldRoot/home/jtojnar/projects/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:85:11:
while evaluating anonymous function at /media/OldRoot/home/jtojnar/projects/nixpkgs/maintainers/scripts/update.nix:116:50, called from undefined position:
while evaluating ‘packageByName’ at /media/OldRoot/home/jtojnar/projects/nixpkgs/maintainers/scripts/update.nix:50:19, called from /media/OldRoot/home/jtojnar/projects/nixpkgs/maintainers/scripts/update.nix:63:10:
Package with an attribute name `firefox-devedition-bin` does have an `passthru.updateScript` defined.
```

When trying to update packages by maintainer’s name, it fails for a different reason: #28876

## Technical details

* System: NixOS 18.03.git.7913ba8
* Nix version: 1.11.14
* Nixpkgs version: 86e6e8016d0f9280167745c19d394311be0f9002
* Sandboxing enabled: yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28875
