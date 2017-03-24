From: "frigatefreedom" <frigatefreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SDDM can not find QtQuick module
Date: Fri, 24 Mar 2017 14:04:45 +0000
Message-ID: <24290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24290
X-GitHub-Login: frigatefreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After system upgrade SDDM do not show interface, there is just black screen with white cursor. LightDM works properly.

In journalctl a lot of errors like this:

'мар 24 17:36:54 ASUS sddm-greeter[1022]: qrc:/theme/Main.qml:26:1: module "QtQuick" is not installed
мар 24 17:36:54 ASUS sddm-greeter[1022]: Fallback to embedded theme'

### Steps to reproduce

Put in configuration.nix: 'services.xserver.displayManager.sddm.enable = true;'
Upgrade system via 'nixos-rebuild switch --upgrade'

## Technical details

* System: 17.03beta667.6b9a2f6 (Gorilla)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: "17.03beta667.6b9a2f6"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24290
