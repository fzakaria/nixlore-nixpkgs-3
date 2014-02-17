From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] grsecurity: add gradm, paxctl, and pax-utils
Date: Mon, 17 Feb 2014 17:54:33 +0000
Message-ID: <1765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1765
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds 3 packages you might typically want with a grsec deployment.

The pieces here basically overlap some of with #1187 (which I found after I wrote my own `gradm` package). This also installs the udev rules for `gradm`.

Unlike the work by @wizeman it doesn't attempt to properly mark JIT binaries via `paxctl` - it only adds the packages. But I think there's no reason to hold back the packages even without this.

And `pax-utils` is from the Hardened Gentoo project, and includes some useful utilities (like `pspax`).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1765
base-commit: 09b23658069eee3f070aec5585938c968dc6e5dc
