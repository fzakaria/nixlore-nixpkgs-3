From: "erosennin" <erosennin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gajim: add missing setuptools dependency
Date: Tue, 24 Sep 2019 16:06:24 +0000
Message-ID: <69366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69366
X-GitHub-Login: erosennin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Gajim crashes because of missing `pkg_resources` module which part of `setuptools`:
```
Traceback (most recent call last):
  File "/nix/store/21glmpkw51vm6pjfw6khj5szl05rczpi-gajim-1.1.3/bin/..gajim-wrapped-wrapped", line 11, in <module>
    sys.exit(main())
  File "/nix/store/21glmpkw51vm6pjfw6khj5szl05rczpi-gajim-1.1.3/lib/python3.7/site-packages/gajim/gajim.py", line 123, in main
    _init_gui('GTK')
  File "/nix/store/21glmpkw51vm6pjfw6khj5szl05rczpi-gajim-1.1.3/lib/python3.7/site-packages/gajim/gajim.py", line 49, in _init_gui
    _init_gtk()
  File "/nix/store/21glmpkw51vm6pjfw6khj5szl05rczpi-gajim-1.1.3/lib/python3.7/site-packages/gajim/gajim.py", line 70, in _init_gtk
    from gajim import gtkexcepthook
  File "/nix/store/21glmpkw51vm6pjfw6khj5szl05rczpi-gajim-1.1.3/lib/python3.7/site-packages/gajim/gtkexcepthook.py", line 42, in <module>
    from gajim.common import configpaths
  File "/nix/store/21glmpkw51vm6pjfw6khj5szl05rczpi-gajim-1.1.3/lib/python3.7/site-packages/gajim/common/configpaths.py", line 242, in <module>
    _paths = ConfigPaths()
  File "/nix/store/21glmpkw51vm6pjfw6khj5szl05rczpi-gajim-1.1.3/lib/python3.7/site-packages/gajim/common/configpaths.py", line 131, in __init__
    import pkg_resources
ModuleNotFoundError: No module named 'pkg_resources'

```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @raskin @aszlig @abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69366
base-commit: a7bf8161fa834a602278c15fcbdd955656b3aed8
