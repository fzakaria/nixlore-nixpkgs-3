From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `qmake -query` gives wrong output
Date: Mon, 25 Feb 2019 16:36:59 +0000
Message-ID: <56357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56357
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`qmake -query` is used to find the parts of the Qt installation. Some values are wrong.

`QT_INSTALL_HEADERS` gives `/nix/store/...-qtbase-5.11.1/include`. This should be `/nix/store/...-qtbase-5.11.1-dev/include`.

`QT_INSTALL_PLUGINS` gives `/nix/store/...-qtbase-5.11.1/lib/qt-5.11/plugins`. This should be `/nix/store/...-qtbase-5.11.1-bin/lib/qt-5.11/plugins`.

### Steps to reproduce

Run `qmake -query`.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.17, NixOS, 18.09.1985.749a3a0d00b (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1985.749a3a0d00b"`
 - channels(oever): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56357
