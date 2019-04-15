From: "LinArcX" <LinArcX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't detect kit when create new qtquickapplication
Date: Mon, 15 Apr 2019 09:00:11 +0000
Message-ID: <59582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59582
X-GitHub-Login: LinArcX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I can create console and widget based applications in qt creator(actually it can detect kit successfully), but if i want to choose qtquickapplication,there is no kit to selection:

https://raw.githubusercontent.com/LinArcX/Ganje/master/Images/LinArcx/Screenshot%20from%202019-04-15%2013-26-39.png

Also in Qt Versions tab, i have one warning:
> abi detection failed make sure to use a matching compiler when building

https://raw.githubusercontent.com/LinArcX/Ganje/master/Images/LinArcx/Screenshot%20from%202019-04-16%2011-54-50.png

### Steps to reproduce

install direnv and create shell.nix in the root of your project and paste these lines into it:
```
{ pkgs ? import <nixpkgs> {} }:
  pkgs.mkShell {
    buildInputs = [
                    pkgs.qt5.full
                    pkgs.gcc
                    pkgs.qt5.qtquickcontrols2
                    pkgs.qt5.qtquickcontrols
                    pkgs.qtcreator
                    pkgs.qt5.qtdoc
                    pkgs.clang-analyzer
                    pkgs.clang-tools
                  ];
}
```
and then run qtcretor.

Also i tested it with nix-shell with same behavior:

nix-shell -p qt5Full -p qtcreator --run qtcreator

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
- system: `"x86_64-linux"`
 - host os: `Linux 4.19.33, NixOS, 19.09pre174426.acbdaa569f4 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.09pre174426.acbdaa569f4"`
 - channels(linarcx): `"nixos-19.09pre174426.acbdaa569f4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59582
