From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.pyproj: 2.2.1 -> 2.2.2
Date: Thu, 01 Aug 2019 18:31:26 +0000
Message-ID: <65740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65740
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change
Noticed it was out of date on repology.

They haven't released to pypi yet, so I used github.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @
```
$ nix path-info -Sh ./result
/nix/store/ijp2jrsvrj4gby3yxpsw9spvf2lp3h0g-python2.7-pyproj-2.2.2       163.6M
```
qgis is broken on master, but the other packages are still able to build
```
[11 built (1 failed), 29 copied (890.0 MiB), 187.7 MiB DL]
error: build of '/nix/store/4m6brw0dnk3aw40xcnp06xpp74a3bxjn-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/65740
2 package failed to build:
qgis qgis-unwrapped

12 package were build:
python27Packages.basemap python27Packages.cartopy python27Packages.geopandas python27Packages.owslib python27Packages.pyproj python27Packages.pyspread python37Packages.basemap python37Packages.cartopy python37Packages.geopandas python37Packages.osmnx python37Packages.owslib python37Packages.pyproj
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65740
base-commit: ac0d7ef8705a493a6284af5b7d8f39d66a212a6b
