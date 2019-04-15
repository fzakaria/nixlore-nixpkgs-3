From: "LinArcX" <LinArcX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot open qt cretor help
Date: Mon, 15 Apr 2019 08:26:40 +0000
Message-ID: <59580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59580
X-GitHub-Login: LinArcX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Hi. when i want to open documentation in qtcreator i get this error, and i can't see any documentation:
`QTextBrowser: No document for qthelp://org.qt-project.qtcreator.462/doc/index.html`

### Steps to reproduce
install direnv and create `shell.nix` in the root of your project and paste these lines into it:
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

`nix-shell -p qt5Full -p qtcreator --run qtcreator`

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.33, NixOS, 19.09pre174426.acbdaa569f4 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.09pre174426.acbdaa569f4"`
 - channels(linarcx): `"nixos-19.09pre174426.acbdaa569f4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59580
