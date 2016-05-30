From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libinput: 1.3.0 -> 1.3.1
Date: Mon, 30 May 2016 19:08:54 +0000
Message-ID: <15838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15838
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[Changelog](https://lists.freedesktop.org/archives/wayland-devel/2016-May/029126.html)

> libinput 1.3.1 is now available. 
> 
> Some fixes to touchpads that wobble too much on small interactions (affected
> are the Lenovo Yoga 2 and a bunch of ALPS touchpads).
> The pressure change check we used to detect finger releases has been
> adjusted to just apply to the Lenovo *50 and *60 series, it didn't work too
> well on other touchpads and resulted in jerky motion.
> An error message was generated for 3-finger swipes on some touchads that had
> gestures disabled, this is fixed now.
> Finally, couple of doc fixes and the missing svg files were added so the
> tarball is complete now.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15838
base-commit: 2661511cdb39bd7612dd5311b46420785fc1eac8
