From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [19.09] gdal: 3.0.1 -> 3.0.3
Date: Wed, 05 Feb 2020 09:11:10 +0000
Message-ID: <79257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79257
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update GDAL/OGR to 3.0.3

(cherry picked from commit e8aa909fa7536862d7636f4035a777e0f3ef8f33)

`001.3_0_1.darwin.patch` isn't needed anymore, because the change it made is part of [the QGIS 3.0.3 code](https://github.com/OSGeo/gdal/releases/tag/3.0.3): OSGeo/gdal@db666328f5131aa435d147636cec72d5b6dc981f

`CVE-2019-17545.patch` isn't needed anymore, because the change it made (OSGeo/gdal@148115fcc40f1651a5d15fa34c9a8c528e7147bb) is part of [the QGIS 3.0.3 code](https://github.com/OSGeo/gdal/releases/tag/3.0.3).

###### Motivation for this change

(Backport of #78774)

GDAL/OGR 3.0.3 contains bugfixes to be shipped with QGIS 3.10.2 (#78755)

See [mailing list post about lib versions in QGIS](https://lists.osgeo.org/pipermail/qgis-developer/2020-January/060056.html) and [blog post recommending to upgrade QGIS](https://blog.qgis.org/2020/01/24/public-service-announcement-update-to-the-latest-point-release-now/).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `LC_ALL=C.utf-8 nix run nixpkgs.nixpkgs-review -c nixpkgs-review rev -b release-19.09 931c6103f1e6ae874ab52f203389479cffef64e9` (output see below
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Output of `nixpkgs-review rev`
(click to expand)
```
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs release-19.09:refs/nixpkgs-review/0
From https://github.com/NixOS/nixpkgs
 + 2ec5c4adf9e...4e3aa3de412 release-19.09 -> refs/nixpkgs-review/0  (forced update)
$ git worktree add /home/das-g/.cache/nixpkgs-review/rev-931c6103f1e6ae874ab52f203389479cffef64e9-1/nixpkgs 4e3aa3de412249ac422272d7ee9193934e6a958f
Preparing worktree (detached HEAD 4e3aa3de412)
HEAD is now at 4e3aa3de412 Merge pull request #79225 from primeos/signal-desktop-backport
$ nix-env -f /home/das-g/.cache/nixpkgs-review/rev-931c6103f1e6ae874ab52f203389479cffef64e9-1/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 931c6103f1e6ae874ab52f203389479cffef64e9
Updating 4e3aa3de412..931c6103f1e
Fast-forward
 pkgs/development/libraries/gdal/001.3_0_1.darwin.patch | 29 -----------------------------
 pkgs/development/libraries/gdal/default.nix            | 14 ++------------
 2 files changed, 2 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/development/libraries/gdal/001.3_0_1.darwin.patch
$ nix-env -f /home/das-g/.cache/nixpkgs-review/rev-931c6103f1e6ae874ab52f203389479cffef64e9-1/nixpkgs -qaP --xml --out-path --show-trace --meta
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/das-g/.cache/nixpkgs-review/rev-931c6103f1e6ae874ab52f203389479cffef64e9-1/build.nix
[28 built, 537 copied (3877.8 MiB), 741.2 MiB DL]
21 package built:
gdal grass libLAS mapnik mysqlWorkbench openorienteering-mapper postgis postgresql11Packages.postgis python27Packages.cartopy python27Packages.python-mapnik python27Packages.tilestache python27Packages.worldengine python37Packages.cartopy python37Packages.gdal python37Packages.python-mapnik python37Packages.worldengine qgis qgis-unwrapped qlandkartegt qmapshack saga

$ nix-shell /home/das-g/.cache/nixpkgs-review/rev-931c6103f1e6ae874ab52f203389479cffef64e9-1/shell.nix
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/5h35s50503spks8gkxdv3kk4szz8vx9g-bash-interactive-4.4-p23-dev
copying path '/nix/store/5h35s50503spks8gkxdv3kk4szz8vx9g-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...

[nix-shell:~/.cache/nixpkgs-review/rev-931c6103f1e6ae874ab52f203389479cffef64e9-1]$
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/79257
base-commit: 4e3aa3de412249ac422272d7ee9193934e6a958f
