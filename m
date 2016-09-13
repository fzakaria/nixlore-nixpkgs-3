From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] freerdp: allow weston to build against unstable with --enable-rdp-compositor
Date: Tue, 13 Sep 2016 11:14:49 +0000
Message-ID: <18556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18556
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Weston fails to build due to recent changes in freerdp.

I checked with Arch Linux where weston is **not** built with the rdp compositor.

I honestly have no clue if this is needed, but at this moment we have to pick one of these 3:

a) revert the latest freerdp patches and remain on an old and vulnerable version
b) remove the rdp compositor support from weston
c) keep weston broken

Offhand option B sounds like the lessor evil to me.

cc: @joachifm
###### Things done
- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18556
base-commit: 1781e955779397e4c39d406909823841210df962
