From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] [WIP] pivy: 20101207 -> 0.6.5a1pre
Date: Sat, 09 Mar 2019 14:15:23 +0000
Message-ID: <57121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57121
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Updates coin3d, soqt and pivy to latest version. I was able to upstream most of the patches quickly but one is still outstanding.

pivy is now installed from the repository managed by FreeCAD, as it contains a lot important patches we would need to apply anyway. I choose a pre release version, because upstream failed to release a version so far that contains all of debians patches.

Main software that uses pivy is freecad, which I briefly tested as well.

Also addresses #54491.

###### Things to do

- [ ] Depends on #57097 being merged into staging and then master, because ```pivy``` uses ```qmake -query``` to find its dependencies. The needed commit is included to simplify testing.

- [ ] Secondly, testing of coin3d and pivy also needs to be fixed, as it is available but broken.

###### Things done

- [x] Tested using sandboxing
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/57121
base-commit: 777e94d903795d5028865d0bb0b76fef330eabb7
