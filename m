From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?attribute_=E2=80=98cn-outline=E2=80=99_missing_on_darwin_(emacs?= =?utf-8?q?)?=
Date: Sat, 11 Nov 2017 02:06:33 +0000
Message-ID: <31510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31510
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Running this gives me an error:
```
$ nix-env --arg config.allowBroken false -f. -qaA emacsPackagesNg.melpaPackages
error: attribute ‘cn-outline’ missing, at /Users/mbauer/Projects/nixpkgs/pkgs/applications/editors/emacs-modes/melpa-packages.nix:54:31
```
Seems to be an issue with the broken override not working in this case?

/cc @ttuegel @mdorman

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
macOS

* Nix version: (run `nix-env --version`)
nix-env (Nix) 1.11.15

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
18.03pre119383.eafd703a63

* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31510
