From: "Havvy" <Havvy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gtkLibs: remove by inlining into gnome2
Date: Sat, 02 Jul 2016 12:11:55 +0000
Message-ID: <16665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16665
X-GitHub-Login: Havvy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I've been told that gtkLibs is useless since it hides dependencies. The only user of it in nixpkgs itself is gnome2. As such, inlining and removing it simplifies the overall structure a small amount.

I don't actually know how to test this, but as it's a local refactoring, I couldn't imagine anything breaking, but those who know Nix more than me should probably weigh in there. If anything, my computer doesn't have the resources to build the entirety of gnome2 and everything that depends on it.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).  (I think?)

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16665
base-commit: 24b3fa1ae6e140f10b14f357d54d525ad35cfda1
