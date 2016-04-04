From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: open-vm-tools fails to compile on nixos-unstable
Date: Mon, 04 Apr 2016 06:20:18 +0000
Message-ID: <14436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14436
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

open-vm-tools fails to build on nixos-unstable

Fails with a lot of `'Bool' does not name a type` messages:

```
/tmp/nix-build-open-vm-tools-9.10.0-2476743.drv-0/open-vm-tools-9.10.0-2476743/lib/include/unicodeTypes.h:476:1: error: 'Bool' does not name a type
```
### Steps to reproduce
1. Set `services.vmwareGuest.enable = true;`
2. `nixos-rebuild test`
## Technical details
- System: 16.09pre79453.32b7b00 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre79453.32b7b00"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14436
