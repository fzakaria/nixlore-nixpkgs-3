From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] pidgin: fix gstreamer plugin path
Date: Sun, 06 Mar 2016 23:14:55 +0000
Message-ID: <13722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13722
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [x] Built on platform(s): NixOS (x86_64)
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

This fixes #13719 by adding a wrapper around pidgin. I've also added `gst_plugins_good` to `buildInputs` this should fix #10556 but I haven't confirmed this yet.

cc @vcunat, @ben0x539, @fuzzy-id.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13722
base-commit: e82dcd70e44238dd6a9b30cc3359e5a5f0139e8a
