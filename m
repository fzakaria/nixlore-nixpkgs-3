From: "elinorbgr" <elinorbgr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] drbd: Fix incorrect substitution in derivation
Date: Mon, 05 Jun 2017 14:25:09 +0000
Message-ID: <26403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26403
X-GitHub-Login: elinorbgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Prior to this, the build failed as the generated udev rules file refers to a non-existing file, due to an incorrect substitution.

The patched version is currently running on my nixos box and successfully connected to an other drbd node.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26403
base-commit: 7c476b98df084f2ea174c2a01d959c63b2979a5f
