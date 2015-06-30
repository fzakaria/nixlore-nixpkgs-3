From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] U-Boot: Refactor, update & new board+QEMU support
Date: Tue, 30 Jun 2015 09:01:29 +0000
Message-ID: <8571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8571
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to latest release, clean up the expression & add meta, and change the defconfig selection mechanism. Instead of selecting the defconfig based on stdenv.platform.uboot,
provide different ubootFoo packages. Otherwise we couldn't easily build
U-Boots for different platforms than what we are currently running on.

cc @viric. The sheevaplug patches didn't apply anymore (though the other of them has been applied upstream), so the config one needs to be redone (or change the patch to use the extlinux.conf format if feasible for that board). Or we could keep the old default.nix around as well.

I left the dummy `ubootChooser` (used by the uImage generation) function around for now, I can clean it up later if uImages are still needed by some boards.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8571
base-commit: e0038d7571f6eed78961309fd1a9b4ea4a91e719
