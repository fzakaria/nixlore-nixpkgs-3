From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-install fails with grub1
Date: Mon, 16 Apr 2018 23:30:10 +0000
Message-ID: <39025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39025
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`nixos-install` fails with grub1, see [failed test on hydra](https://hydra.nixos.org/build/72901730), which is locally reproducible. The installation process looks ok until `grub-install` fails with multiple errors.

(not sure why we still support grub1, but it should work as long as we do...)

### Steps to reproduce

`nix-build '<nixpkgs/nixos/tests/installer.nix>' -A grub1`

## Technical details

nixos `18.03.132008.ad771371fb2` , fails on master as well.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39025
