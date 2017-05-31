From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bcache udev rules not installed outside initrd
Date: Wed, 31 May 2017 19:11:01 +0000
Message-ID: <26281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26281
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bcache-tools` installs udev rules into the initrd but not into the main system. As a result, symlinks to bcache devices from `/dev/disk/by-uuid` and `/dev/disk/by-label` are missing.

Adding `bcache-tools` to `services.udev.packages` doesn't quite suffice as a workaround because of a hardcoded reference to `/bin/sh`. Instead I had to copy the contents of `69-bcache.rules` into `services.udev.extraRules` and replace `/bin/sh` with `${pkgs.stdenv.shell}`.

cc @bjornfor

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26281
