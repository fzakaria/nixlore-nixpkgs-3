From: "Matthew Bauer" <matthew.bauer@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] all-packages: use recurseOnHydra
Date: Tue, 17 Jul 2018 15:15:26 +0000
Message-ID: <43670.patch.1a77c3adfe85@nixpkgs.nixlore.dev>
In-Reply-To: <43670@nixpkgs.nixlore.dev>
References: <43670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43670/commits/1a77c3adfe854ce3e16e21d91aea73dbef7f3970
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will significantly improve times to run ‘nix-env -qa’. Instead of
using recurseIntoAttrs we use recurseOnHydra. This is usually what is
desired.

$ time nix-env -qa -f before >/dev/null
8.319 secs

$ time nix-env -qa -f after >/dev/null
3.805 secs
---
 pkgs/top-level/all-packages.nix | 202 ++++++++++++++++----------------
 1 file changed, 101 insertions(+), 101 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 56c4473c71f2..68d0aa35e470 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -670,7 +670,7 @@ with pkgs;
 
   pass = callPackage ../tools/security/pass { };
 
-  passExtensions = recurseIntoAttrs pass.extensions;
+  passExtensions = recurseOnHydra pass.extensions;
 
   asc-key-to-qr-code-gif = callPackage ../tools/security/asc-key-to-qr-code-gif { };
 
@@ -724,7 +724,7 @@ with pkgs;
 
   androidsdk_extras = self.androidenv.androidsdk_8_0_extras;
 
-  webos = recurseIntoAttrs {
+  webos = recurseOnHydra {
     cmake-modules = callPackage ../development/mobile/webos/cmake-modules.nix { };
 
     novacom = callPackage ../development/mobile/webos/novacom.nix { };
@@ -1782,7 +1782,7 @@ with pkgs;
 
   ibus-qt = callPackage ../tools/inputmethods/ibus/ibus-qt.nix { };
 
-  ibus-engines = recurseIntoAttrs {
+  ibus-engines = recurseOnHydra {
     anthy = callPackage ../tools/inputmethods/ibus-engines/ibus-anthy { };
 
     hangul = callPackage ../tools/inputmethods/ibus-engines/ibus-hangul { };
@@ -2216,7 +2216,7 @@ with pkgs;
 
   emscriptenfastcomp = emscriptenfastcompPackages.emscriptenfastcomp;
 
-  emscriptenPackages = recurseIntoAttrs (callPackage ./emscripten-packages.nix { });
+  emscriptenPackages = recurseOnHydra (callPackage ./emscripten-packages.nix { });
 
   emscriptenStdenv = stdenv // { mkDerivation = buildEmscriptenPackage; };
 
@@ -2235,7 +2235,7 @@ with pkgs;
   elasticsearch5 = callPackage ../servers/search/elasticsearch/5.x.nix { };
   elasticsearch6 = callPackage ../servers/search/elasticsearch/6.x.nix { };
 
-  elasticsearchPlugins = recurseIntoAttrs (
+  elasticsearchPlugins = recurseOnHydra (
     callPackage ../servers/search/elasticsearch/plugins.nix { }
   );
 
@@ -2330,7 +2330,7 @@ with pkgs;
     plugins = [];
   };
 
-  fcitx-engines = recurseIntoAttrs {
+  fcitx-engines = recurseOnHydra {
 
     anthy = callPackage ../tools/inputmethods/fcitx-engines/fcitx-anthy { };
 
@@ -2567,7 +2567,7 @@ with pkgs;
 
   gawp = callPackage ../tools/misc/gawp { };
 
-  gazeboSimulator = recurseIntoAttrs rec {
+  gazeboSimulator = recurseOnHydra rec {
     sdformat = gazeboSimulator.sdformat4;
 
     sdformat3 = callPackage ../development/libraries/sdformat/3.nix { };
@@ -2777,7 +2777,7 @@ with pkgs;
   grails = callPackage ../development/web/grails { jdk = null; };
 
   graylog = callPackage ../tools/misc/graylog { };
-  graylogPlugins = recurseIntoAttrs (
+  graylogPlugins = recurseOnHydra (
     callPackage ../tools/misc/graylog/plugins.nix { }
   );
 
@@ -3115,7 +3115,7 @@ with pkgs;
       irods
       irods-icommands;
 
-  ignition = recurseIntoAttrs {
+  ignition = recurseOnHydra {
 
     math = callPackage ../development/libraries/ignition-math { };
 
@@ -3478,7 +3478,7 @@ with pkgs;
 
   netdata = callPackage ../tools/system/netdata { };
 
-  netsurf = recurseIntoAttrs (let callPackage = newScope pkgs.netsurf; in rec {
+  netsurf = recurseOnHydra (let callPackage = newScope pkgs.netsurf; in rec {
     # ui could be gtk, sixel or framebuffer. Note that console display (sixel)
     # requires a terminal that supports `sixel` capabilities such as mlterm
     # or xterm -ti 340
@@ -3951,7 +3951,7 @@ with pkgs;
 
   mt-st = callPackage ../tools/backup/mt-st {};
 
-  multitran = recurseIntoAttrs (let callPackage = newScope pkgs.multitran; in rec {
+  multitran = recurseOnHydra (let callPackage = newScope pkgs.multitran; in rec {
     multitrandata = callPackage ../tools/text/multitran/data { };
 
     libbtree = callPackage ../tools/text/multitran/libbtree { };
@@ -5397,7 +5397,7 @@ with pkgs;
 
   tmuxinator = callPackage ../tools/misc/tmuxinator { };
 
-  tmuxPlugins = recurseIntoAttrs (callPackage ../misc/tmux-plugins { });
+  tmuxPlugins = recurseOnHydra (callPackage ../misc/tmux-plugins { });
 
   tmsu = callPackage ../tools/filesystems/tmsu { };
 
@@ -6247,7 +6247,7 @@ with pkgs;
 
   eql = callPackage ../development/compilers/eql {};
 
-  elmPackages = recurseIntoAttrs (callPackage ../development/compilers/elm { });
+  elmPackages = recurseOnHydra (callPackage ../development/compilers/elm { });
 
   apache-flex-sdk = callPackage ../development/compilers/apache-flex-sdk { };
 
@@ -6584,7 +6584,7 @@ with pkgs;
 
   inherit (ocamlPackages.haxe) haxe_3_2 haxe_3_4;
   haxe = haxe_3_4;
-  haxePackages = recurseIntoAttrs (callPackage ./haxe-packages.nix { });
+  haxePackages = recurseOnHydra (callPackage ./haxe-packages.nix { });
   inherit (haxePackages) hxcpp;
 
   hhvm = callPackage ../development/compilers/hhvm { };
@@ -6607,7 +6607,7 @@ with pkgs;
     ocamlPackages = ocaml-ng.ocamlPackages_4_06;
   };
 
-  dotnetPackages = recurseIntoAttrs (callPackage ./dotnet-packages.nix {});
+  dotnetPackages = recurseOnHydra (callPackage ./dotnet-packages.nix {});
 
   glslang = callPackage ../development/compilers/glslang { };
 
@@ -6837,7 +6837,7 @@ with pkgs;
   llvm_35 = llvmPackages_35.llvm;
   llvm_34 = llvmPackages_34.llvm;
 
-  llvmPackages = recurseIntoAttrs llvmPackages_5;
+  llvmPackages = recurseOnHydra llvmPackages_5;
 
   llvmPackages_34 = callPackage ../development/compilers/llvm/3.4 ({
     isl = isl_0_12;
@@ -6908,7 +6908,7 @@ with pkgs;
 
   manticore = callPackage ../development/compilers/manticore { };
 
-  mentorToolchains = recurseIntoAttrs (
+  mentorToolchains = recurseOnHydra (
     pkgsi686Linux.callPackage ../development/compilers/mentor {}
   );
 
@@ -6991,7 +6991,7 @@ with pkgs;
 
   ocaml-ng = callPackage ./ocaml-packages.nix { };
 
-  ocamlPackages = recurseIntoAttrs ocaml-ng.ocamlPackages;
+  ocamlPackages = recurseOnHydra ocaml-ng.ocamlPackages;
 
   orc = callPackage ../development/compilers/orc { };
 
@@ -7044,7 +7044,7 @@ with pkgs;
 
   defaultCrateOverrides = callPackage ../build-support/rust/default-crate-overrides.nix { };
 
-  rustPlatform = recurseIntoAttrs (makeRustPlatform rust);
+  rustPlatform = recurseOnHydra (makeRustPlatform rust);
 
   makeRustPlatform = rust: lib.fix (self:
     let
@@ -7339,9 +7339,9 @@ with pkgs;
   lua5 = lua5_2_compat;
   lua = lua5;
 
-  lua51Packages = recurseIntoAttrs (callPackage ./lua-packages.nix { lua = lua5_1; });
-  lua52Packages = recurseIntoAttrs (callPackage ./lua-packages.nix { lua = lua5_2; });
-  luajitPackages = recurseIntoAttrs (callPackage ./lua-packages.nix { lua = luajit; });
+  lua51Packages = recurseOnHydra (callPackage ./lua-packages.nix { lua = lua5_1; });
+  lua52Packages = recurseOnHydra (callPackage ./lua-packages.nix { lua = lua5_2; });
+  luajitPackages = recurseOnHydra (callPackage ./lua-packages.nix { lua = luajit; });
 
   luaPackages = lua52Packages;
 
@@ -7417,19 +7417,19 @@ with pkgs;
   php = php72;
   phpPackages = php72Packages;
 
-  php56Packages = recurseIntoAttrs (callPackage ./php-packages.nix {
+  php56Packages = recurseOnHydra (callPackage ./php-packages.nix {
     php = php56;
   });
 
-  php70Packages = recurseIntoAttrs (callPackage ./php-packages.nix {
+  php70Packages = recurseOnHydra (callPackage ./php-packages.nix {
     php = php70;
   });
 
-  php71Packages = recurseIntoAttrs (callPackage ./php-packages.nix {
+  php71Packages = recurseOnHydra (callPackage ./php-packages.nix {
     php = php71;
   });
 
-  php72Packages = recurseIntoAttrs (callPackage ./php-packages.nix {
+  php72Packages = recurseOnHydra (callPackage ./php-packages.nix {
     php = php72;
   });
 
@@ -7462,7 +7462,7 @@ with pkgs;
   pure = callPackage ../development/interpreters/pure {
     llvm = llvm_35;
   };
-  purePackages = recurseIntoAttrs (callPackage ./pure-packages.nix {});
+  purePackages = recurseOnHydra (callPackage ./pure-packages.nix {});
 
   # Python interpreters. All standard library modules are included except for tkinter, which is
   # available as `pythonPackages.tkinter` and can be used as any other Python package.
@@ -7516,10 +7516,10 @@ with pkgs;
   };
 
   # Python package sets.
-  python27Packages = lib.hiPrioSet (recurseIntoAttrs python27.pkgs);
+  python27Packages = lib.hiPrioSet (recurseOnHydra python27.pkgs);
   python34Packages = python34.pkgs;
   python35Packages = python35.pkgs;
-  python36Packages = recurseIntoAttrs python36.pkgs;
+  python36Packages = recurseOnHydra python36.pkgs;
   python37Packages = python37.pkgs;
   pypyPackages = pypy.pkgs;
 
@@ -7528,7 +7528,7 @@ with pkgs;
 
   python2nix = callPackage ../tools/package-management/python2nix { };
 
-  pythonDocs = recurseIntoAttrs (callPackage ../development/interpreters/python/cpython/docs {});
+  pythonDocs = recurseOnHydra (callPackage ../development/interpreters/python/cpython/docs {});
 
   pypi2nix = callPackage ../development/tools/pypi2nix {
     pythonPackages = python3Packages;
@@ -8166,7 +8166,7 @@ with pkgs;
   gnumake42 = callPackage ../development/tools/build-managers/gnumake/4.2 { };
   gnumake = gnumake42;
 
-  gnustep = recurseIntoAttrs (callPackage ../desktops/gnustep {});
+  gnustep = recurseOnHydra (callPackage ../desktops/gnustep {});
 
   gob2 = callPackage ../development/tools/misc/gob2 { };
 
@@ -8741,7 +8741,7 @@ with pkgs;
 
   aspell = callPackage ../development/libraries/aspell { };
 
-  aspellDicts = recurseIntoAttrs (callPackages ../development/libraries/aspell/dictionaries.nix {});
+  aspellDicts = recurseOnHydra (callPackages ../development/libraries/aspell/dictionaries.nix {});
 
   aspellWithDicts = callPackage ../development/libraries/aspell/aspell-with-dicts.nix {
     aspell = aspell.override { searchNixProfiles = false; };
@@ -9027,7 +9027,7 @@ with pkgs;
   dotconf = callPackage ../development/libraries/dotconf { };
 
   # Multi-arch "drivers" which we want to build for i686.
-  driversi686Linux = recurseIntoAttrs {
+  driversi686Linux = recurseOnHydra {
     inherit (pkgsi686Linux)
       mesa_drivers
       vaapiIntel
@@ -9436,7 +9436,7 @@ with pkgs;
 
   gsettings-qt = libsForQt5.callPackage ../development/libraries/gsettings-qt { };
 
-  gst_all_1 = recurseIntoAttrs(callPackage ../development/libraries/gstreamer {
+  gst_all_1 = recurseOnHydra(callPackage ../development/libraries/gstreamer {
     callPackage = pkgs.newScope (pkgs // { libav = pkgs.ffmpeg; });
   });
 
@@ -9691,7 +9691,7 @@ with pkgs;
 
   hunspell = callPackage ../development/libraries/hunspell { };
 
-  hunspellDicts = recurseIntoAttrs (callPackages ../development/libraries/hunspell/dictionaries.nix {});
+  hunspellDicts = recurseOnHydra (callPackages ../development/libraries/hunspell/dictionaries.nix {});
 
   hunspellWithDicts = dicts: callPackage ../development/libraries/hunspell/wrapper.nix { inherit dicts; };
 
@@ -9821,7 +9821,7 @@ with pkgs;
         inherit lib fetchurl;
       };
     in
-      recurseIntoAttrs (makeOverridable mkFrameworks attrs);
+      recurseOnHydra (makeOverridable mkFrameworks attrs);
 
   keybinder = callPackage ../development/libraries/keybinder {
     automake = automake111x;
@@ -9843,7 +9843,7 @@ with pkgs;
     type = "lib";
   };
 
-  languageMachines = recurseIntoAttrs (import ../development/libraries/languagemachines/packages.nix { inherit callPackage; });
+  languageMachines = recurseOnHydra (import ../development/libraries/languagemachines/packages.nix { inherit callPackage; });
 
   lasso = callPackage ../development/libraries/lasso { };
 
@@ -11435,7 +11435,7 @@ with pkgs;
     developerBuild = true;
   });
 
-  qt56 = recurseIntoAttrs (makeOverridable
+  qt56 = recurseOnHydra (makeOverridable
     (import ../development/libraries/qt-5/5.6) {
       inherit newScope;
       inherit stdenv fetchurl makeSetupHook makeWrapper;
@@ -11449,7 +11449,7 @@ with pkgs;
 
   libsForQt56 = lib.makeScope qt56.newScope mkLibsForQt5;
 
-  qt59 = recurseIntoAttrs (makeOverridable
+  qt59 = recurseOnHydra (makeOverridable
     (import ../development/libraries/qt-5/5.9) {
       inherit newScope;
       inherit stdenv fetchurl makeSetupHook makeWrapper;
@@ -11464,7 +11464,7 @@ with pkgs;
 
   libsForQt59 = lib.makeScope qt59.newScope mkLibsForQt5;
 
-  qt511 = recurseIntoAttrs (makeOverridable
+  qt511 = recurseOnHydra (makeOverridable
     (import ../development/libraries/qt-5/5.11) {
       inherit newScope;
       inherit stdenv fetchurl fetchFromGitHub makeSetupHook makeWrapper;
@@ -11477,7 +11477,7 @@ with pkgs;
       inherit (gnome3) gtk3 dconf;
     });
 
-  libsForQt511 = recurseIntoAttrs (lib.makeScope qt511.newScope mkLibsForQt5);
+  libsForQt511 = recurseOnHydra (lib.makeScope qt511.newScope mkLibsForQt5);
 
   qt5 = qt511;
   libsForQt5 = libsForQt511;
@@ -12063,7 +12063,7 @@ with pkgs;
 
   unixODBC = callPackage ../development/libraries/unixODBC { };
 
-  unixODBCDrivers = recurseIntoAttrs (callPackages ../development/libraries/unixODBCDrivers {});
+  unixODBCDrivers = recurseOnHydra (callPackages ../development/libraries/unixODBCDrivers {});
 
   ustr = callPackage ../development/libraries/ustr { };
 
@@ -12489,7 +12489,7 @@ with pkgs;
 
   ### DEVELOPMENT / JAVA MODULES
 
-  javaPackages = recurseIntoAttrs (callPackage ./java-packages.nix { });
+  javaPackages = recurseOnHydra (callPackage ./java-packages.nix { });
 
   ### DEVELOPMENT / LISP MODULES
 
@@ -12514,7 +12514,7 @@ with pkgs;
     inherit clwrapper;
   };
 
-  lispPackages = recurseIntoAttrs (quicklispPackages_asdf_3_1 //
+  lispPackages = recurseOnHydra (quicklispPackages_asdf_3_1 //
     lispPackagesFor ((wrapLisp sbcl).override { asdf = asdf_3_1; }));
 
   quicklispPackagesFor = clwrapper: callPackage ../development/lisp-modules/quicklisp-to-nix.nix {
@@ -12530,7 +12530,7 @@ with pkgs;
 
   buildPerlPackage = callPackage ../development/perl-modules/generic perl;
 
-  perlPackages = recurseIntoAttrs (callPackage ./perl-packages.nix {
+  perlPackages = recurseOnHydra (callPackage ./perl-packages.nix {
     overrides = (config.perlPackageOverrides or (p: {})) pkgs;
   });
 
@@ -12696,7 +12696,7 @@ with pkgs;
       libmaa = callPackage ../servers/dict/libmaa.nix {};
   };
 
-  dictdDBs = recurseIntoAttrs (callPackages ../servers/dict/dictd-db.nix {});
+  dictdDBs = recurseOnHydra (callPackages ../servers/dict/dictd-db.nix {});
 
   dictDBCollector = callPackage ../servers/dict/dictd-db-collector.nix {};
 
@@ -13320,7 +13320,7 @@ with pkgs;
     inherit (darwin.apple_sdk.libs) Xplugin;
   };
 
-  xorg = recurseIntoAttrs (lib.callPackagesWith pkgs ../servers/x11/xorg {
+  xorg = recurseOnHydra (lib.callPackagesWith pkgs ../servers/x11/xorg {
     inherit clangStdenv fetchurl fetchgit fetchpatch stdenv intltool freetype fontconfig
       libxslt expat libpng zlib perl mesa_drivers spice-protocol libunwind
       dbus libuuid openssl gperf m4 libevdev tradcpp libinput mcpp makeWrapper autoreconfHook
@@ -13344,7 +13344,7 @@ with pkgs;
 
   youtrack = callPackage ../servers/jetbrains/youtrack.nix { };
 
-  zabbix = recurseIntoAttrs (callPackages ../servers/monitoring/zabbix {});
+  zabbix = recurseOnHydra (callPackages ../servers/monitoring/zabbix {});
 
   zabbix20 = callPackage ../servers/monitoring/zabbix/2.0.nix { };
   zabbix22 = callPackage ../servers/monitoring/zabbix/2.2.nix { };
@@ -13587,7 +13587,7 @@ with pkgs;
   nmon = callPackage ../os-specific/linux/nmon { };
 
   # GNU/Hurd core packages.
-  gnu = recurseIntoAttrs (callPackage ../os-specific/gnu {
+  gnu = recurseOnHydra (callPackage ../os-specific/gnu {
     inherit platform;
   });
 
@@ -13991,17 +13991,17 @@ with pkgs;
   linuxPackages_beagleboard = linuxPackagesFor pkgs.linux_beagleboard;
   linuxPackages_mptcp = linuxPackagesFor pkgs.linux_mptcp;
   linuxPackages_rpi = linuxPackagesFor pkgs.linux_rpi;
-  linuxPackages_4_4 = recurseIntoAttrs (linuxPackagesFor pkgs.linux_4_4);
-  linuxPackages_4_9 = recurseIntoAttrs (linuxPackagesFor pkgs.linux_4_9);
-  linuxPackages_4_14 = recurseIntoAttrs (linuxPackagesFor pkgs.linux_4_14);
-  linuxPackages_4_17 = recurseIntoAttrs (linuxPackagesFor pkgs.linux_4_17);
+  linuxPackages_4_4 = recurseOnHydra (linuxPackagesFor pkgs.linux_4_4);
+  linuxPackages_4_9 = recurseOnHydra (linuxPackagesFor pkgs.linux_4_9);
+  linuxPackages_4_14 = recurseOnHydra (linuxPackagesFor pkgs.linux_4_14);
+  linuxPackages_4_17 = recurseOnHydra (linuxPackagesFor pkgs.linux_4_17);
   # Don't forget to update linuxPackages_latest!
 
-  # Intentionally lacks recurseIntoAttrs, as -rc kernels will quite likely break out-of-tree modules and cause failed Hydra builds.
+  # Intentionally lacks recurseOnHydra, as -rc kernels will quite likely break out-of-tree modules and cause failed Hydra builds.
   linuxPackages_testing = linuxPackagesFor pkgs.linux_testing;
 
   linuxPackages_custom = { version, src, configfile, allowImportFromDerivation ? true }:
-    recurseIntoAttrs (linuxPackagesFor (pkgs.linuxManualConfig {
+    recurseOnHydra (linuxPackagesFor (pkgs.linuxManualConfig {
       inherit version src configfile stdenv allowImportFromDerivation;
       inherit (stdenv) hostPlatform;
     }));
@@ -14020,12 +14020,12 @@ with pkgs;
     in tinyLinuxPackages.kernel;
 
   # Build a kernel with bcachefs module
-  linuxPackages_testing_bcachefs = recurseIntoAttrs (linuxPackagesFor pkgs.linux_testing_bcachefs);
+  linuxPackages_testing_bcachefs = recurseOnHydra (linuxPackagesFor pkgs.linux_testing_bcachefs);
 
   # Build a kernel for Xen dom0
-  linuxPackages_xen_dom0 = recurseIntoAttrs (linuxPackagesFor (pkgs.linux.override { features.xen_dom0=true; }));
+  linuxPackages_xen_dom0 = recurseOnHydra (linuxPackagesFor (pkgs.linux.override { features.xen_dom0=true; }));
 
-  linuxPackages_latest_xen_dom0 = recurseIntoAttrs (linuxPackagesFor (pkgs.linux_latest.override { features.xen_dom0=true; }));
+  linuxPackages_latest_xen_dom0 = recurseOnHydra (linuxPackagesFor (pkgs.linux_latest.override { features.xen_dom0=true; }));
 
   # Hardened linux
   hardenedLinuxPackagesFor = kernel: linuxPackagesFor (kernel.override {
@@ -14035,25 +14035,25 @@ with pkgs;
     };
   });
 
-  linuxPackages_hardened = recurseIntoAttrs (hardenedLinuxPackagesFor pkgs.linux);
+  linuxPackages_hardened = recurseOnHydra (hardenedLinuxPackagesFor pkgs.linux);
   linux_hardened = linuxPackages_hardened.kernel;
 
-  linuxPackages_latest_hardened = recurseIntoAttrs (hardenedLinuxPackagesFor pkgs.linux_latest);
+  linuxPackages_latest_hardened = recurseOnHydra (hardenedLinuxPackagesFor pkgs.linux_latest);
   linux_latest_hardened = linuxPackages_latest_hardened.kernel;
 
-  linuxPackages_xen_dom0_hardened = recurseIntoAttrs (hardenedLinuxPackagesFor (pkgs.linux.override { features.xen_dom0=true; }));
+  linuxPackages_xen_dom0_hardened = recurseOnHydra (hardenedLinuxPackagesFor (pkgs.linux.override { features.xen_dom0=true; }));
 
-  linuxPackages_latest_xen_dom0_hardened = recurseIntoAttrs (hardenedLinuxPackagesFor (pkgs.linux_latest.override { features.xen_dom0=true; }));
+  linuxPackages_latest_xen_dom0_hardened = recurseOnHydra (hardenedLinuxPackagesFor (pkgs.linux_latest.override { features.xen_dom0=true; }));
 
-  linuxPackages_copperhead_lts = recurseIntoAttrs (hardenedLinuxPackagesFor pkgs.linux_copperhead_lts);
+  linuxPackages_copperhead_lts = recurseOnHydra (hardenedLinuxPackagesFor pkgs.linux_copperhead_lts);
 
   # Samus kernels
-  linuxPackages_samus_4_12 = recurseIntoAttrs (linuxPackagesFor pkgs.linux_samus_4_12);
+  linuxPackages_samus_4_12 = recurseOnHydra (linuxPackagesFor pkgs.linux_samus_4_12);
   linuxPackages_samus_latest = linuxPackages_samus_4_12;
   linux_samus_latest = linuxPackages_samus_latest.kernel;
 
   # Hardkernel (Odroid) kernels.
-  linuxPackages_hardkernel_4_14 = recurseIntoAttrs (linuxPackagesFor pkgs.linux_hardkernel_4_14);
+  linuxPackages_hardkernel_4_14 = recurseOnHydra (linuxPackagesFor pkgs.linux_hardkernel_4_14);
   linuxPackages_hardkernel_latest = linuxPackages_hardkernel_4_14;
   linux_hardkernel_latest = linuxPackages_hardkernel_latest.kernel;
 
@@ -14804,7 +14804,7 @@ with pkgs;
   # lohit-fonts.kannada lohit-fonts.malayalam lohit-fonts.marathi lohit-fonts.nepali lohit-fonts.odia
   # lohit-fonts.tamil-classical lohit-fonts.tamil lohit-fonts.telugu
   # lohit-fonts.kashmiri lohit-fonts.konkani lohit-fonts.maithili lohit-fonts.sindhi
-  lohit-fonts = recurseIntoAttrs ( callPackages ../data/fonts/lohit-fonts { } );
+  lohit-fonts = recurseOnHydra ( callPackages ../data/fonts/lohit-fonts { } );
 
   maia-icon-theme = callPackage ../data/icons/maia-icon-theme { };
 
@@ -15203,7 +15203,7 @@ with pkgs;
 
   schismtracker = callPackage ../applications/audio/schismtracker { };
 
-  altcoins = recurseIntoAttrs ( callPackage ../applications/altcoins { } );
+  altcoins = recurseOnHydra ( callPackage ../applications/altcoins { } );
 
   bitcoin = altcoins.bitcoin;
   clightning = altcoins.clightning;
@@ -15327,7 +15327,7 @@ with pkgs;
 
   bitmeter = callPackage ../applications/audio/bitmeter { };
 
-  bitscope = recurseIntoAttrs
+  bitscope = recurseOnHydra
     (callPackage ../applications/science/electronics/bitscope/packages.nix { });
 
   bitwig-studio1 =  callPackage ../applications/audio/bitwig-studio/bitwig-studio1.nix {
@@ -15709,7 +15709,7 @@ with pkgs;
 
   eaglemode = callPackage ../applications/misc/eaglemode { };
 
-  eclipses = recurseIntoAttrs (callPackage ../applications/editors/eclipse {
+  eclipses = recurseOnHydra (callPackage ../applications/editors/eclipse {
     jdk = jdk10;
   });
 
@@ -16194,7 +16194,7 @@ with pkgs;
 
   filezilla = callPackage ../applications/networking/ftp/filezilla { };
 
-  firefoxPackages = recurseIntoAttrs (callPackage ../applications/networking/browsers/firefox/packages.nix {
+  firefoxPackages = recurseOnHydra (callPackage ../applications/networking/browsers/firefox/packages.nix {
     callPackage = pkgs.newScope {
       inherit (gnome2) libIDL;
       libpng = libpng_apng;
@@ -16343,13 +16343,13 @@ with pkgs;
     plugins = null; # All packaged plugins enabled, if not explicit plugin list supplied
   };
 
-  gimpPlugins = recurseIntoAttrs (callPackage ../applications/graphics/gimp/plugins {});
+  gimpPlugins = recurseOnHydra (callPackage ../applications/graphics/gimp/plugins {});
 
   girara = callPackage ../applications/misc/girara {
     gtk = gtk3;
   };
 
-  gitAndTools = recurseIntoAttrs (callPackage ../applications/version-management/git-and-tools {});
+  gitAndTools = recurseOnHydra (callPackage ../applications/version-management/git-and-tools {});
 
   inherit (gitAndTools) git gitFull gitSVN git-cola svn2git git-radar git-secret git-secrets transcrypt git-crypt;
 
@@ -16406,7 +16406,7 @@ with pkgs;
     libart = pkgs.gnome2.libart_lgpl;
   };
 
-  jetbrains = (recurseIntoAttrs (callPackages ../applications/editors/jetbrains {
+  jetbrains = (recurseOnHydra (callPackages ../applications/editors/jetbrains {
     jdk = jetbrains.jdk;
     androidsdk = androidsdk_extras;
   }) // {
@@ -16871,7 +16871,7 @@ with pkgs;
         inherit okteta;
       };
     in
-      recurseIntoAttrs (makeOverridable mkApplications attrs);
+      recurseOnHydra (makeOverridable mkApplications attrs);
 
   inherit (kdeApplications)
     akonadi akregator ark dolphin ffmpegthumbs filelight gwenview k3b
@@ -17811,7 +17811,7 @@ with pkgs;
     gtksharp = gtk-sharp-2_0;
   };
 
-  plover = recurseIntoAttrs (callPackage ../applications/misc/plover { });
+  plover = recurseOnHydra (callPackage ../applications/misc/plover { });
 
   plugin-torture = callPackage ../applications/audio/plugin-torture { };
 
@@ -18241,7 +18241,7 @@ with pkgs;
 
   linuxstopmotion = callPackage ../applications/video/linuxstopmotion { };
 
-  sweethome3d = recurseIntoAttrs (  (callPackage ../applications/misc/sweethome3d { })
+  sweethome3d = recurseOnHydra (  (callPackage ../applications/misc/sweethome3d { })
                                  // (callPackage ../applications/misc/sweethome3d/editors.nix {
                                       sweethome3dApp = sweethome3d.application;
                                     })
@@ -18310,7 +18310,7 @@ with pkgs;
 
   smartgithg = callPackage ../applications/version-management/smartgithg { };
 
-  slimThemes = recurseIntoAttrs (callPackage ../applications/display-managers/slim/themes.nix {});
+  slimThemes = recurseOnHydra (callPackage ../applications/display-managers/slim/themes.nix {});
 
   smartdeblur = callPackage ../applications/graphics/smartdeblur { };
 
@@ -18381,7 +18381,7 @@ with pkgs;
 
   sublime = callPackage ../applications/editors/sublime/2 { };
 
-  sublime3Packages = recurseIntoAttrs (callPackage ../applications/editors/sublime/3/packages.nix { });
+  sublime3Packages = recurseOnHydra (callPackage ../applications/editors/sublime/3/packages.nix { });
 
   sublime3 = sublime3Packages.sublime3;
 
@@ -18575,7 +18575,7 @@ with pkgs;
 
   topydo = callPackage ../applications/misc/topydo {};
 
-  torchPackages = recurseIntoAttrs ( callPackage ../applications/science/machine-learning/torch {
+  torchPackages = recurseOnHydra ( callPackage ../applications/science/machine-learning/torch {
     lua = luajit ;
   } );
 
@@ -18832,7 +18832,7 @@ with pkgs;
 
   vscode-utils = callPackage ../misc/vscode-extensions/vscode-utils.nix {};
 
-  vscode-extensions = recurseIntoAttrs (callPackage ../misc/vscode-extensions {});
+  vscode-extensions = recurseOnHydra (callPackage ../misc/vscode-extensions {});
 
   vue = callPackage ../applications/misc/vue { };
 
@@ -19080,7 +19080,7 @@ with pkgs;
 
   kodiPlain = callPackage ../applications/video/kodi { };
 
-  kodiPlugins = recurseIntoAttrs (callPackage ../applications/video/kodi/plugins.nix {});
+  kodiPlugins = recurseOnHydra (callPackage ../applications/video/kodi/plugins.nix {});
 
   kodi = wrapKodi {
     kodi = kodiPlain;
@@ -19124,7 +19124,7 @@ with pkgs;
 
   xdotool = callPackage ../tools/X11/xdotool { };
 
-  xenPackages = recurseIntoAttrs (callPackage ../applications/virtualization/xen/packages.nix {});
+  xenPackages = recurseOnHydra (callPackage ../applications/virtualization/xen/packages.nix {});
 
   xen = xenPackages.xen-vanilla;
   xen-slim = xenPackages.xen-slim;
@@ -19477,7 +19477,7 @@ with pkgs;
 
   duckmarines = callPackage ../games/duckmarines { love = love_0_9; };
 
-  dwarf-fortress-packages = recurseIntoAttrs (callPackage ../games/dwarf-fortress { });
+  dwarf-fortress-packages = recurseOnHydra (callPackage ../games/dwarf-fortress { });
 
   dwarf-fortress = dwarf-fortress-packages.dwarf-fortress;
 
@@ -19987,7 +19987,7 @@ with pkgs;
 
   ue4 = callPackage ../games/ue4 { };
 
-  ue4demos = recurseIntoAttrs (callPackage ../games/ue4demos { });
+  ue4demos = recurseOnHydra (callPackage ../games/ue4demos { });
 
   ut2004Packages = callPackage ../games/ut2004 { };
 
@@ -20106,16 +20106,16 @@ with pkgs;
 
   clearlooks-phenix = callPackage ../misc/themes/clearlooks-phenix { };
 
-  deepin = recurseIntoAttrs (import ../desktops/deepin {
+  deepin = recurseOnHydra (import ../desktops/deepin {
     inherit pkgs libsForQt5;
     inherit (lib) makeScope;
   });
 
-  enlightenment = recurseIntoAttrs (callPackage ../desktops/enlightenment {
+  enlightenment = recurseOnHydra (callPackage ../desktops/enlightenment {
     callPackage = newScope pkgs.enlightenment;
   });
 
-  gnome2 = recurseIntoAttrs (callPackage ../desktops/gnome-2 {
+  gnome2 = recurseOnHydra (callPackage ../desktops/gnome-2 {
     callPackage = pkgs.newScope pkgs.gnome2;
     self = pkgs.gnome2;
   } // {
@@ -20130,9 +20130,9 @@ with pkgs;
     gtkmm = self.gtkmm2;
   });
 
-  gnome3 = recurseIntoAttrs (callPackage ../desktops/gnome-3 { });
+  gnome3 = recurseOnHydra (callPackage ../desktops/gnome-3 { });
 
-  gnomeExtensions = recurseIntoAttrs {
+  gnomeExtensions = recurseOnHydra {
     appindicator = callPackage ../desktops/gnome-3/extensions/appindicator { };
     battery-status = callPackage ../desktops/gnome-3/extensions/battery-status { };
     caffeine = callPackage ../desktops/gnome-3/extensions/caffeine { };
@@ -20157,16 +20157,16 @@ with pkgs;
 
   lumina = libsForQt5.callPackage ../desktops/lumina { };
 
-  lxqt = recurseIntoAttrs (import ../desktops/lxqt {
+  lxqt = recurseOnHydra (import ../desktops/lxqt {
     inherit pkgs libsForQt5 fetchFromGitHub;
     inherit (lib) makeScope;
   });
 
-  mate = recurseIntoAttrs (callPackage ../desktops/mate { });
+  mate = recurseOnHydra (callPackage ../desktops/mate { });
 
   maxx = callPackage ../desktops/maxx { };
 
-  pantheon = recurseIntoAttrs rec {
+  pantheon = recurseOnHydra rec {
     callPackage = newScope pkgs.pantheon;
     pantheon-terminal = callPackage ../desktops/pantheon/apps/pantheon-terminal { };
   };
@@ -20216,8 +20216,8 @@ with pkgs;
   xfce = xfce4-12;
   xfceUnstable = xfce4-13;
 
-  xfce4-12 = recurseIntoAttrs (callPackage ../desktops/xfce { });
-  xfce4-13 = recurseIntoAttrs (callPackage ../desktops/xfce4-13 { });
+  xfce4-12 = recurseOnHydra (callPackage ../desktops/xfce { });
+  xfce4-13 = recurseOnHydra (callPackage ../desktops/xfce4-13 { });
 
   xrandr-invert-colors = callPackage ../applications/misc/xrandr-invert-colors { };
 
@@ -20231,7 +20231,7 @@ with pkgs;
         inherit (gnome3) gconf gsettings-desktop-schemas;
       };
     in
-      recurseIntoAttrs (makeOverridable mkPlasma5 attrs);
+      recurseOnHydra (makeOverridable mkPlasma5 attrs);
 
   inherit (kdeFrameworks) kded kinit frameworkintegration;
 
@@ -21460,7 +21460,7 @@ with pkgs;
 
   retroarch = wrapRetroArch { retroarch = retroarchBare; };
 
-  libretro = recurseIntoAttrs (callPackage ../misc/emulators/retroarch/cores.nix {
+  libretro = recurseOnHydra (callPackage ../misc/emulators/retroarch/cores.nix {
     retroarch = retroarchBare;
   });
 
@@ -21617,7 +21617,7 @@ with pkgs;
   texFunctions = callPackage ../tools/typesetting/tex/nix pkgs;
 
   # TeX Live; see http://nixos.org/nixpkgs/manual/#sec-language-texlive
-  texlive = recurseIntoAttrs
+  texlive = recurseOnHydra
     (callPackage ../tools/typesetting/tex/texlive { });
 
   ib-tws = callPackage ../applications/office/ib/tws { jdk=oraclejdk8; };
@@ -21671,7 +21671,7 @@ with pkgs;
 
   vimUtils = callPackage ../misc/vim-plugins/vim-utils.nix { };
 
-  vimPlugins = recurseIntoAttrs (callPackage ../misc/vim-plugins {
+  vimPlugins = recurseOnHydra (callPackage ../misc/vim-plugins {
     inherit (darwin.apple_sdk.frameworks) Cocoa CoreFoundation CoreServices;
     llvmPackages = llvmPackages_39;
   });
@@ -21710,8 +21710,8 @@ with pkgs;
       minimal base full stable unstable staging;
   });
 
-  winePackages = recurseIntoAttrs (winePackagesFor (config.wine.build or "wine32"));
-  wineWowPackages = recurseIntoAttrs (winePackagesFor "wineWow");
+  winePackages = recurseOnHydra (winePackagesFor (config.wine.build or "wine32"));
+  wineWowPackages = recurseOnHydra (winePackagesFor "wineWow");
 
   wine = winePackages.full;
 
@@ -21816,7 +21816,7 @@ with pkgs;
 
   znc = callPackage ../applications/networking/znc { };
 
-  zncModules = recurseIntoAttrs (
+  zncModules = recurseOnHydra (
     callPackage ../applications/networking/znc/modules.nix { }
   );
 
