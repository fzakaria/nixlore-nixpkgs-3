From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cantarell-fonts build broken (GNOME 3 dependency)
Date: Tue, 20 Nov 2018 20:31:52 +0000
Message-ID: <50855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50855
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On the `release-18.09` branch, the `cantarell-fonts` package fails to build with the following errors:
```
building
build flags: -j4 -l4
[1/1] Generating org.gnome.cantarell.metainfo.xml_merge with a custom command.
FAILED: appstream/org.gnome.cantarell.metainfo.xml
/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python3.6m /nix/store/0wrv6cips8sfzk04ca67w6vlsgy4lb3z-meson-0.46.1/bin/meson --internal msgfmthelper ../appstream/org.gnome.cantarell.metainfo.xml.in appstream/org.gnome.cantarell.metainfo.xml xml ../appstream/./
msgfmt: cannot locate ITS rules for ../appstream/org.gnome.cantarell.metainfo.xml.in
ninja: build stopped: subcommand failed.
builder for '/nix/store/52vznnzqs7iz60w7a2wln0xg13w5nkhg-cantarell-fonts-0.100.drv' failed with exit code 1
error: build of '/nix/store/52vznnzqs7iz60w7a2wln0xg13w5nkhg-cantarell-fonts-0.100.drv' failed
```
### Steps to reproduce

Change the hash in `pkgs/data/fonts/cantarell-fonts/default.nix` and then:
`nix-build '<nixpkgs>' -A cantarell-fonts`

## Technical details

Hydra has a successful build of the `cantarell-fonts` package cached as of September 3rd (due to `cantarell-fonts` being a fixed-output derivation), but if you force it to build locally it will fail.

As far as I can tell, the build fails because the `GETTEXTDATADIRS` environment variable is not defined. Instead, there is a `GETTEXTDATADIRS_FOR_BUILD` variable defined (but it's not being used?).

If I add the following line to the `cantarell-fonts/default.nix` file it will build successfuly:
```
  preBuild = ''export GETTEXTDATADIRS="$GETTEXTDATADIRS_FOR_BUILD"'';
```
However, I'm pretty sure that this isn't the correct solution.

This seems related to #33524, #33458 and #40139.

cc @Ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50855
