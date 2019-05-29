From: "d3rped" <d3rped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] krita: 4.1.8 -> 4.2.0
Date: Wed, 29 May 2019 11:10:41 +0000
Message-ID: <62212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62212
X-GitHub-Login: d3rped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Krita 4.2.0 has been [released](https://krita.org/en/krita-4-2-release-notes/).

###### Things done
- Updated version number and checksum
- Added new dependency [quazip](https://krita.org/en/item/new-test-builds-changes-to-flow-and-saving-loading/)

###### Things to do
- [ ] we may need to update qt5, are [these changes](https://phabricator.kde.org/T10838) already in nixpkgs?
- [ ] update [gmic_krita_qt](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/graphics/gmic_krita_qt/default.nix), I should probably make a [separate PR](https://github.com/NixOS/nixpkgs/pull/62270) for that. (haven't used this so far, ?the current version seems to work with Krita 4.2.0 though?)
- [x] **DONE:** I'm not really familiar with CMake magic, I've set `QUAZIP_INCLUDE_DIR` and `QUAZIP_LIBRARIES` as environment variables but they are still not found during build...  the relevant CMake files can be found [here](https://github.com/KDE/krita/blob/v4.2.0/CMakeLists.txt#L778) and [here](https://github.com/KDE/krita/blob/v4.2.0/libs/store/CMakeLists.txt).
- [x] **DONE:** It now fails bceause ~~there are ?missing functions? in quazip~~ I'm an idiot - `QUAZIP_LIBRARIES` does not expect a directory.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62212
base-commit: 7eb4b833aab5ae203b76f497678174637df18487
