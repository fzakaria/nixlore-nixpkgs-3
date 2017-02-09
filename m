From: "SuprDewd" <SuprDewd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kbfs: 1.0.2 -> 20170209.d1db463
Date: Thu, 09 Feb 2017 21:22:26 +0000
Message-ID: <22601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22601
X-GitHub-Login: SuprDewd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
kbfs is out of date.

###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I'm bumping keybase's version simultaneously in #22600. Both programs seem to be actively developed over at [Keybase](https://github.com/keybase), but it seems that they've stopped making formal releases for keybase, and there were never any formal releases for kbfs. Instead they seem to be something like a rolling release (see [https://s3.amazonaws.com/prerelease.keybase.io/linux_binaries/deb/index.html](here)). I picked the commits for keybase/kbfs based on (at the time of writing this) newest entry in that list.

This also fixes some warnings that were being generated due to a slight mismatch between the current versions (in nixpkgs) of keybase and kbfs. See  #22375.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22601
base-commit: fb7c701573d07d930fec22ba1a78531532eb07aa
