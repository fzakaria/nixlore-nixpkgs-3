From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] make automatic go package maintenance possible
Date: Sat, 05 Mar 2016 23:15:17 +0000
Message-ID: <13701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13701
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [x] Built on platform(s): NixOS / Linux
- [x] Manually tested that all previously working builds continue to build successfully.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

This should make it possible to (eventually) automatically update all go packages via some tooling, by moving the revisions and checksums into a separate JSON file.

The hashes and revisions were extracted using a program I wrote based on @jwiegley's excellent `hnix` parser. I could also update the Nix file programmatically, but white space and comments wouldn't be preserved, so in the interest of keeping the diffs and blames clean, I did that part by hand.

I've verified that all of the previously working go-packages still work after this change.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13701
base-commit: e7cfccbcc2416b39e03b771527673b718dfb3bce
