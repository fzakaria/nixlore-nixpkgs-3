From: "s1lvester" <s1lvester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] keepassx2-http: init at 2.0.2 | second try.
Date: Sat, 27 Aug 2016 15:15:44 +0000
Message-ID: <18039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18039
X-GitHub-Login: s1lvester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

keepassX2 is an qt-based frontend for kdbx-files. Compared with keepass (which offers an http-interface for browser integration via plugin) we don't need to run mono to use keepass2 files.
kepassX2 however doesn't provide broser-integration, so good people like droidmonkey patched the http-plugin into keepassX. So this is basically a derivation of the keepassX-Code with additional functionality.

Unfortunately I lost control over git... So i closed #17778 deleted my remote branches and opened this one.
###### Things done
- [X] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18039
base-commit: 5793a14c369f741f49d5d54a88f6024990d96420
