From: "tollb" <tollb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python-mapnik: 3.0.16 -> unstable-2020-02-24
Date: Tue, 03 Mar 2020 15:52:07 +0000
Message-ID: <81628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81628
X-GitHub-Login: tollb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to fix build errors with mapnik 3.0.23, along with other pending
upstream commits.

Upstream has not tagged a python-mapnik release since 2017. This
unstable commit, however, is also the basis for the python-mapnik
package in Debian testing.

NOTE: This PR is dependent on #81537 (or other fix to GDAL build).

###### Motivation for this change

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

nixpkgs-review was run on this PR on top of #81537:
Result of `nixpkgs-review` [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:
- gdata-sharp

  1 package failed to build:
- mysqlWorkbench (mysql-workbench)

  27 package built:
- gdal (python37Packages.gdal)
  - grass
  - libLAS
  - mapnik
  - mapproxy
  - merkaartor
  - openorienteering-mapper
  - perl528Packages.Tirex
  - perl530Packages.Tirex
  - postgis (postgresql11Packages.postgis)
  - python27Packages.cartopy
  - python27Packages.gdal
  - python27Packages.python-mapnik
  - python27Packages.tilestache
  - python27Packages.worldengine
  - python37Packages.cartopy
  - python37Packages.python-mapnik
  - python37Packages.worldengine
  - python38Packages.cartopy
  - python38Packages.gdal
  - python38Packages.python-mapnik
  - python38Packages.worldengine
  - qgis
  - qgis-unwrapped
  - qlandkartegt
  - qmapshack
  - saga

NOTE: The mysql-workbench package that failed to build has not built successfully since 2019-09-30 on hydra and the reason appears unrelated, see: https://hydra.nixos.org/build/113768418

---
GitHub: https://github.com/NixOS/nixpkgs/pull/81628
base-commit: c70840206ac109c2630629d3986bc66cc55ccd2f
