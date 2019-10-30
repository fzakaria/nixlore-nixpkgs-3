From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.qscintilla-qt5: fix build
Date: Wed, 30 Oct 2019 14:19:54 +0000
Message-ID: <72302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72302
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9209dcf0303d6e85ae5741943d009aa54a579173)

###### Motivation for this change

Backport #71641 to make QGIS (and other applications depending on `pythonPackages.qscintilla-qt5`, if any) available on NixOS 19.09. See also https://github.com/NixOS/nixpkgs/pull/71646#issuecomment-545883615

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip -b release-19.09"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @lsix

### results of running executable files in `./results/*/bin/` produced by `nix-review ...`:

#### looking fine:

(at least as far as I can tell)

qscintilla-qt5 executables (click to expand)
- ```bash
  results/python27Packages.qscintilla-qt5/bin/pylupdate5 -version
  ```
  ```
  pylupdate5 v5.13.0
  ```
- ```bash
  results/python27Packages.qscintilla-qt5/bin/pyrcc5 -version
  ```
  ```
  pyrcc5 v5.13.0
  ```
- ```bash
  results/python27Packages.qscintilla-qt5/bin/pyuic5 --version
  ```
  ```
  Python User Interface Compiler 5.13.0 for Qt version 5.12.3
  ```
- ```bash
  results/python37Packages.qscintilla-qt5/bin/pylupdate5 -version
  ```
  ```
  pylupdate5 v5.13.0
  ```
- ```bash
  results/python37Packages.qscintilla-qt5/bin/pyrcc5 -version
  ```
  ```
  pyrcc5 v5.13.0
  ```
- ```bash
  results/python37Packages.qscintilla-qt5/bin/pyuic5 --version
  ```
  ```
  Python User Interface Compiler 5.13.0 for Qt version 5.12.3
  ```
#### not working out of the box:

- ```bash
  results/qgis/bin/qgis_bench
  ```
  ```
  Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
  qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
  This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

  Aborted (core dumped)
  ```
- ```bash
  results/qgis/bin/qgis
  ```
  ```
  Info: Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
  Warning: Could not find the Qt platform plugin "xcb" in ""
  Fatal: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

  QGIS died on signal -1Aborted (core dumped)
  ```
... and the same for qgis-unwrapped (click to expand)
- ```bash
  results/qgis-unwrapped/bin/qgis_bench
  ```
  ```
  Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
  qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
  This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

  Aborted (core dumped)
  ```
- ```bash
  results/qgis-unwrapped/bin/qgis
  ```
  ```
  Info: Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
  Warning: Could not find the Qt platform plugin "xcb" in ""
  Fatal: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

  QGIS died on signal -1Aborted (core dumped)
  ```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72302
base-commit: 12f5d47ef277ba3106a50f91d41b3750cf68f8e7
