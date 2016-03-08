From: "tavyc" <tavyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_raspberrypifw:_Patch_the_ELF_binaries_to_set_the_co?= =?utf-8?q?rrect_dynamic_link=E2=80=A6?=
Date: Tue, 08 Mar 2016 18:04:51 +0000
Message-ID: <13766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13766
X-GitHub-Login: tavyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [x] Built on platform(s): NixOS
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

This fixes the precompiled executables in raspberrypifw to have the correct dynamic linker and RPATH to work on NixOS.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13766
base-commit: 392bde8809297d2e764c505fe94031d68a99406a
