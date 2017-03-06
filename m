From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pnmixer: 0.7 -> 0.7.1-rc1
Date: Mon, 06 Mar 2017 10:20:43 +0000
Message-ID: <23550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23550
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

New release candidate with [improvements](https://github.com/nicklan/pnmixer/releases):



- Improvements:
  - Handle cards without mute switch by graying out the switch
  - Replace deprecated GtkTable with GtkGrid
- Translations:
  - Use modern 'gettext' instead of 'intltool'
  - New translations: Serbian
- Build infrastructure:
  - Switch from Autotools to CMake
  - Make the build reproducible
  - Simplify travis build and only build on debian:unstable

###### Things done

- [x] Tested using sandboxing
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
GitHub: https://github.com/NixOS/nixpkgs/pull/23550
base-commit: 4ae0e8c9a9e3b8aff7d50b28adbfde884170ec1f
