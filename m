From: "truh" <truh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xalan-c: executable not added to PATH
Date: Sun, 04 Sep 2016 19:58:38 +0000
Message-ID: <18300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18300
X-GitHub-Login: truh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The executable Xalan is not added to PATH with package installation. Executing Xalan is therefore not easily possible.

The expression found [here](https://github.com/NixOS/nixpkgs/blob/52b64cedec801770287eb0fa42263732bf2ab562/pkgs/development/libraries/xalanc/default.nix) adds a prefix `usr/` to each of the files in the package. Removing the prefix fixes this issue but breaks the package [libdigidocpp](https://github.com/NixOS/nixpkgs/blob/52b64cedec801770287eb0fa42263732bf2ab562/pkgs/development/libraries/libdigidocpp/default.nix).

Package is maintained by @jagajaga.
### Steps to reproduce

```
$ nix-shell -p xalanc
$ Xalan
bash: Xalan: command not found
```
## Technical details
- System: 16.09pre87999.20f009d (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre87999.20f009d

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18300
