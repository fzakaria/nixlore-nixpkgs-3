From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS live CD doesn't (auto)activate LVM volumes
Date: Sun, 25 Jun 2017 19:27:20 +0000
Message-ID: <26853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26853
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
To be able to access my LVM volume in the NixOS live CD environment I need to ```vgchange -ay nixos-vg```. Booting a Fedora 25 live CD, however, the very same volume is automatically activated by the system.

Perhaps NixOS can default to activate LVM volumes too?

### Steps to reproduce
1. Boot a system with one or more LVM volumes from the NixOS live CD
2. See that the volumes are inactive (run ```lvscan```).


## Technical details
NixOS 17.03

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26853
