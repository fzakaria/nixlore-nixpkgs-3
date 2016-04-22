From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: modprobe no longer loads facetimehd on resume
Date: Fri, 22 Apr 2016 04:02:11 +0000
Message-ID: <14885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14885
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
Apr 22 11:52:18 silverspark post-resume-start[1804]: FATAL: Could not read '/run/current-system/kernel-modules/lib/modules/4.3.6/extra/facetimehd.ko.xz': Invalid module format
Apr 22 11:52:18 silverspark systemd[1]: post-resume.service: Main process exited, code=exited, status=1/FAILURE
Apr 22 11:52:18 silverspark systemd[1]: Failed to start Post-Resume Actions.
```
### Steps to reproduce

Get a mac with facetimehd support and the following configuration.nix
```
  hardware.facetimehd.enable = true;
  nixpkgs.config.allowUnfree = true;
```
1. Close the laptop lid
2. Open the lid back (might also need to press a key)
## Technical details

I'm running unstable and assuming its broken on 16.03 too.
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  16.09pre79453.32b7b00 (Flounder)
- Nix version: (run `nix-env --version`)
  nix-env (Nix) 1.11.2
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  "16.09pre79453.32b7b00"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14885
