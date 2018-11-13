From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Add setup-hooks for scons and waf
Date: Tue, 13 Nov 2018 02:35:01 +0000
Message-ID: <50293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50293
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds some setup hooks to use in scons and waf build systems. This makes things more modular and easier to make changes with. I think I rewrote everything to use them but I could have missed some. I would appreciate any tips on missing packages. One of the biggest benefits of this, is that it should enable parallel building for a lot of packages that were not specifically passing NIX_BUILD_CORES previously. In addition, it should split the phases correctly. Overall we end up getting rid of about 400 lines of code with this change.

This is kind of a big PR. I am hoping it will be a good change, though, and I've left it as a mass diff. If requested, I can split it up into a few different PRs though.

## Waf

The waf build system is python-based and hosted locally in each package in the executable file named "waf". Unlike CMake, it cannot generate makefiles so we end up having to override the configure, build, and install phases. I've tried to keep these as close to what's in setup.sh as possible. If there is no waf file in the root directory, then we just copy the one hosted in Nixpkgs. Otherwise the only thing you have to add to a package using Waf is "wafHook" into nativeBuildInputs. wafFlags controls the flags specifically passed to waf while configureFlags, buildFlags, and installFlags are still used as in the generic builder.

## Scons

The scons build system is python-based and has a binary named scons. Unlike CMake, it cannot generate makefiles so we end up having to override the build, install, and check phases. I have added the setupHook to the scons package so that integration requires no unique steps - just putting scons in nativeBuildInputs should be enough. sconsFlags controls the flags specifically passed to scons while buildFlags, installFlags, and checkFlags should still be usable. Some packages use different names for the prefix flag. In those cases you will have to set "prefixKey" to something like "PREFIX=" as there are multiple names for the "prefix" used in scons.

## Changed packages
Package affected by this due to using either Scons or Waf:

jackmix klick mixxx nova-filters rhvoice giv mypaint swift-im bombono mapnik serf pythonPackages.Nuitka pythonPackages.pyexiv2 godot hammer toluapp btanks dxx-rebirth endless-sky globulation2 the-powder-toy fceux gpsd mongodb mariadb lprof a2jmidid ams-lv2 ardour fomp guitarix ingen jalv mda_lv2 non patchage hamster-time-tracker kupfer xiphos xfce.xfce4-dockbarx-plugin xfce.xfce4-namebar-plugin dropbox clasp aubio lilv lv2 lvtk ntk raul sratom suil ganv ndn-cxx ns-3 serd sord termbox wxmupen64plus jackaudio pflask blockhash glmark2 weighttp stp ingen

## Removed packages
Some old "unstable" packages have gone outdated. I've gone though any package older than 1 year and removed it from Nixpkgs. The stable version can still be used. Here is the list of packages:

- ingen-unstable
- cataract-unstable
- isyncUnstable
- lv2Unstable
- bspwm-unstable
- sxhkd-unstable
- minisatUnstable
- dosbox-unstable
- xdeltaUnstable

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50293
base-commit: daf3297cb46f73522d021e22c4dc7e0eb6920333
