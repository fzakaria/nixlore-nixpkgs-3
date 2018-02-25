From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] meson: fix rpath fixup
Date: Sun, 25 Feb 2018 01:30:01 +0000
Message-ID: <35513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35513
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
In common distributions, `RPATH` is only needed for internal libraries so meson removes everything else. With Nix, the locations of libraries are not as predictable, therefore we need to keep them in the `RPATH`. See https://github.com/NixOS/nixpkgs/issues/31222#issuecomment-365811634 for more details.

Previously we have just kept the `RPATH` produced by the linker, patching meson not to remove it. This deprived us of potentially replacing it with `install_rpath` provided by project so we had to re-add it manually, and also introduced a vulnerability of keeping build paths in `RPATH`.

This patch restores the clean-up but modifies it so the items starting with `/nix/store` are retained.

This should be relatively safe since the store is immutable, however, there might be some unwanted retainment of [`build_rpath`](http://mesonbuild.com/Release-notes-for-0-42-0.html#added-build_rpath-keyword-argument) if it contains paths from Nix store.

Closes: #31222

###### Things done

- Checked that built ELFs do not contain not found `DT_NEEDED` items.
   - [x] deja-dup (there are some but they were there before and they do not seem to affect function)
   - [x] epiphany (there is one but it does not seem to affect function)
   - [x] gnome3.gnome_shell
   - [x] systemd
   - [ ] ~~wlroots~~ they use a different fixup, let them (@primeos) clean it up themselves

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @brandonedens @rasendubi @yegortimoshenko

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35513
base-commit: 33e6ef179028ab9881d6feb465848c7ecc5c61a8
