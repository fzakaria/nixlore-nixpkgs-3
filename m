From: "jigpu" <jigpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libwacom udev rules missing
Date: Tue, 18 Dec 2018 16:34:19 +0000
Message-ID: <52490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52490
X-GitHub-Login: jigpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The libwacom sources include a `./tools/generate-udev-rules` script that produces udev rules for the devices contained in its database. The xf86-input-wacom driver expects these rules to be installed since they enable the "MatchIsTablet" predicate used in its [70-wacom.conf](https://github.com/linuxwacom/xf86-input-wacom/blob/master/conf/70-wacom.conf) configuration file to work properly. Without these rules present, the Xorg server may incorrectly categorize devices, such as described in https://github.com/linuxwacom/input-wacom/issues/58

See the ".spec" file inside the [libwacom src RPM](https://koji.fedoraproject.org/koji/buildinfo?buildID=1163488) or the "rules" file inside the [debian.tar.xz archive](https://packages.ubuntu.com/cosmic/libwacom-common) for how the "65-libwacom.rules" file is generated, installed, and packaged for Fedora and Ubuntu.

### Steps to reproduce
Based on the bug linked above, I believe the following should reproduce the issue.

1. Install NixOS
2. Connect a Wacom tablet with a "pad" device (e.g. Wacom Intuos Pro)
3. Run `xsetwacom list`
4. Observe that the "stylus" and "eraser" devices are listed, but not the "pad" device.


## Technical details
Not a NixOS user, so I don't have `nix-shell -p nix-info --run "nix-info -m"` results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52490
