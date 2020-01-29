From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gdal: 3.0.1 -> 3.0.3
Date: Wed, 29 Jan 2020 14:59:19 +0000
Message-ID: <78774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78774
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update GDAL/OGR to 3.0.3

`001.3_0_1.darwin.patch` isn't needed anymore, because the change it made is part of [the QGIS 3.0.3 code](https://github.com/OSGeo/gdal/releases/tag/3.0.3): OSGeo/gdal@db666328f5131aa435d147636cec72d5b6dc981f

`CVE-2019-17545.patch` isn't needed anymore, because the change it made (OSGeo/gdal@148115fcc40f1651a5d15fa34c9a8c528e7147bb) is part of [the QGIS 3.0.3 code](https://github.com/OSGeo/gdal/releases/tag/3.0.3).

###### Motivation for this change

GDAL/OGR 3.0.3 contains bugfixes to be shipped with QGIS 3.10.2 (#78755)

See [mailing list post about lib versions in QGIS](https://lists.osgeo.org/pipermail/qgis-developer/2020-January/060056.html) and [blog post recommending to upgrade QGIS](https://blog.qgis.org/2020/01/24/public-service-announcement-update-to-the-latest-point-release-now/).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `LC_ALL=C.utf-8 nix run nixpkgs.nixpkgs-review -c nixpkgs-review wip` (output see below)
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Output of `nixpkgs-review wip`
(click to expand)
```
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
$ git worktree add /home/das-g/.cache/nixpkgs-review/rev-45e01e508a792077c77067467e07bce757932fb6-dirty/nixpkgs 45e01e508a792077c77067467e07bce757932fb6
Preparing worktree (detached HEAD 45e01e508a7)
Updating files: 100% (20862/20862), done.
HEAD is now at 45e01e508a7 Merge pull request #78716 from Ma27/bump-matrix-synapse
$ nix-env -f /home/das-g/.cache/nixpkgs-review/rev-45e01e508a792077c77067467e07bce757932fb6-dirty/nixpkgs -qaP --xml --out-path --show-trace
Applying `nixpkgs` diff...
$ nix-env -f /home/das-g/.cache/nixpkgs-review/rev-45e01e508a792077c77067467e07bce757932fb6-dirty/nixpkgs -qaP --xml --out-path --show-trace --meta
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/das-g/.cache/nixpkgs-review/rev-45e01e508a792077c77067467e07bce757932fb6-dirty/build.nix
builder for '/nix/store/ajbkxbxrrfdz0gbcszslhq41h2arjaar-mysql-workbench-8.0.15.drv' failed with exit code 1; last 10 log lines:
  In file included from ../tools/genobj/genobj.cpp:31:
  ../library/grt/src/grt.h: In member function 'grt::DictRef& grt::DictRef::operator=(const grt::DictRef&)':
  ../library/grt/src/grt.h:1628:20: error: implicitly-declared 'grt::DictRef::DictRef(const grt::DictRef&)' is deprecated [-Werror=deprecated-copy]
   1628 |       DictRef tmp(o);
        |                    ^
  ../library/grt/src/grt.h:1627:21: note: because 'grt::DictRef' has user-provided 'grt::DictRef& grt::DictRef::operator=(const grt::DictRef&)'
   1627 |     inline DictRef &operator=(const DictRef &o) {
        |                     ^~~~~~~~
  cc1plus: all warnings being treated as errors
  ninja: build stopped: subcommand failed.
cannot build derivation '/nix/store/yjbli48jah0hdnrlk5v4g7bs4rkzh4kf-env.drv': 1 dependencies couldn't be built
[33 built (1 failed), 904 copied (5030.3 MiB), 975.7 MiB DL]
error: build of '/nix/store/yjbli48jah0hdnrlk5v4g7bs4rkzh4kf-env.drv' failed
1 package failed to build:
mysqlWorkbench

26 package built:
gdal grass libLAS mapnik merkaartor openorienteering-mapper perl528Packages.Tirex perl530Packages.Tirex postgis python27Packages.cartopy python27Packages.python-mapnik python27Packages.tilestache python27Packages.worldengine python37Packages.cartopy python37Packages.gdal python37Packages.python-mapnik python37Packages.worldengine python38Packages.cartopy python38Packages.gdal python38Packages.python-mapnik python38Packages.worldengine qgis qgis-unwrapped qlandkartegt qmapshack saga

$ nix-shell /home/das-g/.cache/nixpkgs-review/rev-45e01e508a792077c77067467e07bce757932fb6-dirty/shell.nix
these paths will be fetched (0.51 MiB download, 2.47 MiB unpacked):
  /nix/store/b4c1yyiyqwakm37j3z4jqn65ca2c6cv6-bash-interactive-4.4-p23-man
  /nix/store/h3iim69ysaha4v7lgk6s26i57vmwffaw-bash-interactive-4.4-p23-dev
  /nix/store/nf4vz5409fv2pakm64rhm2n2qhivjxfq-bash-interactive-4.4-p23-info
  /nix/store/xnx5rkfhb355d0jczyxpj523hzvksgmj-bash-interactive-4.4-p23-doc
copying path '/nix/store/xnx5rkfhb355d0jczyxpj523hzvksgmj-bash-interactive-4.4-p23-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/nf4vz5409fv2pakm64rhm2n2qhivjxfq-bash-interactive-4.4-p23-info' from 'https://cache.nixos.org'...
copying path '/nix/store/b4c1yyiyqwakm37j3z4jqn65ca2c6cv6-bash-interactive-4.4-p23-man' from 'https://cache.nixos.org'...
copying path '/nix/store/h3iim69ysaha4v7lgk6s26i57vmwffaw-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
```
The build failure of `mysql-workbench-8.0.15` is unrelated to this change. See #78770.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78774
base-commit: 13a4b486b919ea82ceb0c6b010c357ab62ee3b06
