From: "dingxiangfei2009" <dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Google Compute Engine images needs to use ext4 filesystem
Date: Wed, 22 May 2019 06:48:35 +0000
Message-ID: <61859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61859
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Since #57751, GCE images must use `ext` family filesystems in order to auto-resize on first boot.

### Steps to reproduce

Build a simple image by importing `nixos/modules/virtualisation/google-compute-image`, where an assertion failed becaue `fsType` of the disk image is `auto`.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61859
