From: "ZoomRmc" <ZoomRmc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fsck and mount systemd units fail on multidevice bcachefs filesystem
Date: Thu, 07 Nov 2019 10:12:00 +0000
Message-ID: <72970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72970
X-GitHub-Login: ZoomRmc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
fsck systemd unit fails on multidevice bcachefs filesystems with
`Timed out waiting for device /dev/sda1:/dev/sdb1:/dev/sdc1`, thus failing the mount unit being a dependency.
The issue, as I understand, is that `bcachefs mount` expects the used partitions to be separated by colon, while fsck needs them separated by whitespace.

**To Reproduce**
Steps to reproduce the behavior:
1. Create multidevice bcachefs filesystem 
`bcachefs format /dev/sd[ab]1`
2. Add it to your hardware-configuration.nix and rebuild.
`"/mnt" = { device = "/dev/sda1:/dev/sdb1";  fsType = "bcachefs";  };`

**Expected behavior**
Units not failing.

**Metadata**
 - version: `nix-env (Nix) 2.3pre6895_84de821`
 - channels(root): `"nixos-20.03pre200231.7827d3f4497"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72970
