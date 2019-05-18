From: "d3rped" <d3rped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] krita: fixed missing python path
Date: Sat, 18 May 2019 03:33:23 +0000
Message-ID: <61653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61653
X-GitHub-Login: d3rped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fixes [#56042](https://github.com/NixOS/nixpkgs/issues/56042).
Krita no longer complains about not finding PyQt5 and sip (and in consequence no longer segfaults on exit).
```
Traceback (most recent call last):
  File "<string>", line 1, in <module>
ModuleNotFoundError: No module named 'sip'
krita.scripting: "Traceback (most recent call last):"
krita.scripting: "  File \"/nix/store/0a81gj7kskr0nbpd90x93n08xk8snw75-krita-4.1.8/lib/krita-python-libs/krita/__init__.py\", line 7, in <module>"
krita.scripting: "    from .api import *"
krita.scripting: "  File \"/nix/store/0a81gj7kskr0nbpd90x93n08xk8snw75-krita-4.1.8/lib/krita-python-libs/krita/api.py\", line 28, in <module>"
krita.scripting: "    from PyKrita.krita import *"
krita.scripting: "ModuleNotFoundError: No module named 'PyQt5'"
krita.scripting: "Could not import krita"
```
###### Things done
Added a pythonpath wrapper for the krita and kritarunner binaries.
See the postInstall phase of [pyqt5](https://github.com/NixOS/nixpkgs/blob/d27643bc0ae06ed52a5d88aa875d79d1da9ffcb1/pkgs/development/python-modules/pyqt/5.x.nix).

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

###### Things to do/consider
- [x] PyQt5 could be added to pythonpath instead of softlinking it... Are there any guidelines on how such things should be handled?
- [x] Krita still complains about missing icons, ~~we should probably add them~~ it's actually not [relevant](https://kde-bugs-dist.kde.narkive.com/jSF4GX3w/krita-bug-392108-new-qml-failed-to-get-image-from-provider)
- [ ] By default krita expects the font Source Sans Pro to be installed, I'm not sure if it should be included in the package though
- [x] Run some krita python scripts. (only quickly confirmed that Tools -> Scripts -> Scripter works)
---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61653
base-commit: 3edeb5ccd237b769277fe7cce31fb38aea5940fc
