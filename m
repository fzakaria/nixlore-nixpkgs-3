From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/19] Aarch64 (ARM64) support
Date: Tue, 24 Jan 2017 22:21:25 +0000
Message-ID: <22117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22117
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This series adds support for the Aarch64 architecture, which is the 64-bit variant of ARM. I have tested this on a HiKey, Raspberry Pi 3 and some Cavium ThunderX server hardware. For RPi3, an expression for building an SD card image using U-Boot is provided (which should work out-of-the-box). For the rest, UEFI + GRUB is used, which still needs some more work to make GRUB work properly in a serial-only environment.

Most of the changes are quite straightforward except for one change to stdenv. This is needed because a lot of packages using tarballs containing autotools-generated stuff are built with obsolete versions of autotools and don't recognize aarch64. Fortunately, this is easy to work around by looking for files named `config.sub` and `config.guess` and replacing them with new versions. I have added a stdenv hook for that (`updateAutotoolsGnuConfigScriptsHook`), only enabled for aarch64. The current way of enabling that is slightly ugly, any suggestions on doing that in a cleaner way are welcome.

Thanks to @edef1c for testing and some of the patches here, and @grahamc for providing me access for the Cavium ThunderX box.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22117
base-commit: c50c55114264dc369a60efb1735694324d904714
