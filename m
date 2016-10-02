From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs expression broken by python package `uncompyle6`
Date: Sun, 02 Oct 2016 11:52:33 +0000
Message-ID: <19160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19160
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
#19158 includes a reference to `spark_parser` that doesn't exist.
### Steps to reproduce

Try to evaluate the nixpkgs expression and get:
```
error: undefined variable ‘spark_parser’ at /home/mdorman/src/nixpkgs/pkgs/top-level/python-packages.nix:12029:42
```
Without wishing to seem unkind, I have to wonder if these changes were tested at all before being submitted?

@7c6f434c @groxxda
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
- Nix version: (run `nix-env --version`)
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19160
