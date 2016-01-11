From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix NixOS installer tests failures introduced by nixos-rebuild changes
Date: Mon, 11 Jan 2016 19:11:38 +0000
Message-ID: <12324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12324
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR fixes the test failures that were introduced by PR #11279 (which has been reverted on master). This PR reverts the revert and then fixes the error by only building the `out` output of the `nix` build.

I have successfully built the installer tests below:

```
/nix/store/xff610qhznxjv5pi92v28d4pwqyxifdy-vm-test-run-installer-simple
/nix/store/h38fdmazqvcxxbz43naxfjqph0yp9qwa-vm-test-run-installer-separateBoot
/nix/store/7fiajrpkmak0sh5xv0xnd3rh2ikgdmy1-vm-test-run-installer-lvm
/nix/store/rp3qvbzn0am2imhsv172q00zwg9x8qmf-vm-test-run-installer-luksroot
/nix/store/93biziwz2p9a50kziy8kglh2f4pzdmkc-vm-test-run-installer-swraid
/nix/store/3j6yq8qnkpmyb72ypsdw1pzdj04xybwj-vm-test-run-installer-grub1
/nix/store/icvsr0zdavls9rgiqq82a5xasa106nyj-vm-test-run-installer-simpleLabels
/nix/store/117kkfd53gf2aj9l77444sh4g196i6y2-vm-test-run-installer-simpleProvided
/nix/store/s1bsxapmzvgc0p5jid6xhhbvq0da8sjf-vm-test-run-installer-btrfsSimple
```

cc @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12324
base-commit: 23f5e3c90fb4a28a25f7a5dd41b8cf7b9fc4d6fa
