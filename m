From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `useSetUID` has no default value
Date: Thu, 29 Sep 2016 18:15:19 +0000
Message-ID: <19087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19087
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`useSetUID` has no default value
### Steps to reproduce
``` bash
$ nix-env -f. -qaP
error: anonymous function at /home/user/nixpkgs/pkgs/os-specific/linux/pam_usb/default.nix:1:1 called without required argument ‘useSetUID’, at /home/user/nixpkgs/lib/customisation.nix:56:12
```
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  16.03.1299.a8e0739 (Emu)
- Nix version: (run `nix-env --version`)
  nix-env (Nix) 1.11.2
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  423eebde88f277c4218b68931b7577ca187ce6a6

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19087
