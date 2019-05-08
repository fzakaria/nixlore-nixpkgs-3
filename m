From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: X fails to start with modeset(0): failed to set mode: Invalid argument
Date: Wed, 08 May 2019 05:33:44 +0000
Message-ID: <61125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61125
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This is an upstream issue, so I am logging it here in case others are having the same problem.

Due to changes in X 1.20 and recent kernels, X will in some cases fail to start with ```modeset(0): failed to set mode: Invalid argument ```.

The workaround: use ```intel``` instead of ```modesetting``` (on intel hardware).

The kernel is being fixed so 5.1.x should be getting the fix.

We definitely shouldn't do https://github.com/NixOS/nixpkgs/issues/55520 right now...

Reference:
- https://bugs.freedesktop.org/show_bug.cgi?id=109806
- https://gitlab.freedesktop.org/xorg/xserver/issues/542



### Steps to reproduce

1. Upgrade to latest ```nixos-unstable``` (2019-05-07)
2. Use the ```modesetting``` driver
3. Try to run ```sddm```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61125
