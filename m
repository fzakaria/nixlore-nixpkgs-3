From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: can't create folder, " __nix_qt5__/bin": File exists
Date: Wed, 20 Sep 2017 10:17:11 +0000
Message-ID: <29589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29589
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
On nixpkgs-unstable, if you call `nix-shell -A wireshark ~/nixpkgs` twice, then you should see
 `mkdir: impossible de créer le répertoire « /home/teto/wireshark/__nix_qt5__/bin »: File exists` (aka "can't create directory")

Fix might have to do with `pkgs/development/libraries/qt-5/qtbase-setup-hook.sh"`

## Technical details
nixos-version=18.03.git.b20fbd0 (Impala)
nix version: nix-env (Nix) 1.11.15
Nixpkgs version: "18.03.git.b20fbd05e3"
sandboxing disabled

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29589
