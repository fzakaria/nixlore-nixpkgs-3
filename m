From: "matomer" <matomer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grsecurity vanilla doesn't support virtualbox guestadditions but nixos tries to install them anyway
Date: Fri, 23 Sep 2016 19:56:01 +0000
Message-ID: <18892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18892
X-GitHub-Login: matomer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When grsec is enabled and the machine is a virtualbox VM, nixos tries to build the guestadditions against a grsec kernel that isn't compiled with virtualization. This results in strange build failures for GuestAdditions.

The issue is a bit more complicated because the virtualisation is enabled in the hardware-config file and then grsec is enabled in the regular config file, which cause nixos-rebuild to succeed to build the grsec kernel but to fail to build the virtualbox guest additions.
### Steps to reproduce
1. Setup virtualbox VM (optional, this would probably work on any host)
2. Set 'virtualisation.virtualbox.guest.enable = true;'
3. Set 'security.grsecurity.enable = true;'
4. Rebuild (nixos-rebuild switch)
## Technical details
- System: NixOS: 16.09beta335.7617e7e
- Nix version: 1.11.4
- Nixpkgs version: 16.09beta335.7617e7e

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18892
