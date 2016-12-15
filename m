From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: coreutils-8.24: ARM patch hash out of date [does not affect master]
Date: Thu, 15 Dec 2016 14:23:48 +0000
Message-ID: <21179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21179
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The [expression for coreutils 8.24][patch-use] includes an [external patch][patch] required for the package to build on ARM architecture. The hash of this patch has changed recently (though I can't identify exactly how it's changed). The 15.09 release channel, and potentially other channels, includes coreutils 8.24, so this issue causes most source builds of 15.09 on ARM to fail.

Old hash (as recorded in expression): 1dnlszhc8lihhg801i9sz896mlrgfsjfcz62636prb27k5hmixqz
New hash (computed today): 12lm74yahcbyrk6hlhrdgjxlinlalkmha62ygg5p7w8hm66f83yi

This patch looks like it was merged into coreutils mainline in 8.25, so it's no longer explicitly used in the derivation. As such this issue doesn't affect recent versions of NixOS; however, release 15.09, and potentially other releases, do still use coreutils 8.24 and so are affected by this issue.

This should be a simple one-line change, though I don't know what branch to PR against, since this issue doesn't affect master.

### Steps to reproduce

Attempt to build coreutils 8.24 from source on ARM.

## Technical details

* System: NixOS 15.06pre-git (Dingo) on ARM
* Nix version: 1.8
* Nixpkgs version: 15.09.1262.3727911

[patch]: http://git.savannah.gnu.org/cgit/coreutils.git/patch/?id=3ba68f9e64fa2eb8af22d510437a0c6441feb5e0
[patch-use]: https://github.com/NixOS/nixpkgs/blob/release-15.09/pkgs/tools/misc/coreutils/default.nix#L23

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21179
