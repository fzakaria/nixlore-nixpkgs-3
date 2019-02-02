From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] [18.09] qt511: 5.11.1 -> 5.11.3, qt56 & qt59 security fixes
Date: Sat, 02 Feb 2019 17:08:49 +0000
Message-ID: <55089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55089
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Backport of #54986

I recently became aware of a few things in various Qt versions that we ship that we should address:

    CVE-2018-15518, Qt Base: “double free or corruption” in QXmlStreamReader
    CVE-2018-19873, Qt Base: QBmpHandler segfault on malformed BMP file
    CVE-2018-19870, Qt Base: Check for QImage allocation failure in qgifhandler
    CVE-2018-19871, Qt Imageformats: QImage: QTgaFile CPU exhaustion
    CVE-2018-19865, Qt Virtual Keyboard: Qt Virtual Keyboard logs all key presses
    CVE-2018-19869, Qt Svg: Fix crash when parsing malformed url reference

More details can be obtained from the Qt annoucement [1].

[1] blog.qt.io/blog/2018/12/04/qt-5-11-3-released-important-security-updates

cc maintainers @qknight @ttuegel @periklis @bkchr

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/55089
base-commit: fe00e773d1d9a2ee85fc331384600cdc9bd00660
