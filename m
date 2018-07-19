From: "Matthew Bauer" <matthew.bauer@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] all-packages: move recurseIntoAttrs into recurse.nix
Date: Thu, 19 Jul 2018 22:26:38 +0000
Message-ID: <43832.patch.ba44a68d72b5@nixpkgs.nixlore.dev>
In-Reply-To: <43832@nixpkgs.nixlore.dev>
References: <43832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43832/commits/ba44a68d72b5ca28f30e1344e0f009b3351e0d83
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an overlay that will add the recurse attribute for nix-env &
hydra. It can now be disabled with the config.dontRecurse option.
---
 pkgs/top-level/all-packages.nix | 271 +++++++++++++++-----------------
 pkgs/top-level/recurse.nix      | 108 +++++++++++++
 pkgs/top-level/stage.nix        |   5 +
 3 files changed, 243 insertions(+), 141 deletions(-)
 create mode 100644 pkgs/top-level/recurse.nix

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bdc3ca6741eb..cffbc51ebde2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -45,7 +45,7 @@ with pkgs;
     by Hydra.
   '';
 
-  tests = recurseIntoAttrs (callPackages ../test {});
+  tests = callPackages ../test {};
 
   ### Nixpkgs maintainer tools
 
@@ -668,7 +668,7 @@ with pkgs;
 
   pass = callPackage ../tools/security/pass { };
 
-  passExtensions = recurseIntoAttrs pass.extensions;
+  passExtensions = pass.extensions;
 
   asc-key-to-qr-code-gif = callPackage ../tools/security/asc-key-to-qr-code-gif { };
 
@@ -722,7 +722,7 @@ with pkgs;
 
   androidsdk_extras = self.androidenv.androidsdk_8_0_extras;
 
-  webos = recurseIntoAttrs {
+  webos = {
     cmake-modules = callPackage ../development/mobile/webos/cmake-modules.nix { };
 
     novacom = callPackage ../development/mobile/webos/novacom.nix { };
@@ -1780,7 +1780,7 @@ with pkgs;
 
   ibus-qt = callPackage ../tools/inputmethods/ibus/ibus-qt.nix { };
 
-  ibus-engines = recurseIntoAttrs {
+  ibus-engines = {
     anthy = callPackage ../tools/inputmethods/ibus-engines/ibus-anthy { };
 
     hangul = callPackage ../tools/inputmethods/ibus-engines/ibus-hangul { };
@@ -2214,7 +2214,7 @@ with pkgs;
 
   emscriptenfastcomp = emscriptenfastcompPackages.emscriptenfastcomp;
 
-  emscriptenPackages = recurseIntoAttrs (callPackage ./emscripten-packages.nix { });
+  emscriptenPackages = callPackage ./emscripten-packages.nix { };
 
   emscriptenStdenv = stdenv // { mkDerivation = buildEmscriptenPackage; };
 
@@ -2233,9 +2233,7 @@ with pkgs;
   elasticsearch5 = callPackage ../servers/search/elasticsearch/5.x.nix { };
   elasticsearch6 = callPackage ../servers/search/elasticsearch/6.x.nix { };
 
-  elasticsearchPlugins = recurseIntoAttrs (
-    callPackage ../servers/search/elasticsearch/plugins.nix { }
-  );
+  elasticsearchPlugins = callPackage ../servers/search/elasticsearch/plugins.nix { };
 
   embree2 = callPackage ../development/libraries/embree/2.x.nix { };
 
@@ -2328,7 +2326,7 @@ with pkgs;
     plugins = [];
   };
 
-  fcitx-engines = recurseIntoAttrs {
+  fcitx-engines = {
 
     anthy = callPackage ../tools/inputmethods/fcitx-engines/fcitx-anthy { };
 
@@ -2565,7 +2563,7 @@ with pkgs;
 
   gawp = callPackage ../tools/misc/gawp { };
 
-  gazeboSimulator = recurseIntoAttrs rec {
+  gazeboSimulator = rec {
     sdformat = gazeboSimulator.sdformat4;
 
     sdformat3 = callPackage ../development/libraries/sdformat/3.nix { };
@@ -2775,9 +2773,7 @@ with pkgs;
   grails = callPackage ../development/web/grails { jdk = null; };
 
   graylog = callPackage ../tools/misc/graylog { };
-  graylogPlugins = recurseIntoAttrs (
-    callPackage ../tools/misc/graylog/plugins.nix { }
-  );
+  graylogPlugins = callPackage ../tools/misc/graylog/plugins.nix { };
 
   gprof2dot = callPackage ../development/tools/profiling/gprof2dot { };
 
@@ -3117,7 +3113,7 @@ with pkgs;
       irods
       irods-icommands;
 
-  ignition = recurseIntoAttrs {
+  ignition = {
 
     math = callPackage ../development/libraries/ignition-math { };
 
@@ -3480,7 +3476,7 @@ with pkgs;
 
   netdata = callPackage ../tools/system/netdata { };
 
-  netsurf = recurseIntoAttrs (let callPackage = newScope pkgs.netsurf; in rec {
+  netsurf = (let callPackage = newScope pkgs.netsurf; in rec {
     # ui could be gtk, sixel or framebuffer. Note that console display (sixel)
     # requires a terminal that supports `sixel` capabilities such as mlterm
     # or xterm -ti 340
@@ -3954,7 +3950,7 @@ with pkgs;
 
   mt-st = callPackage ../tools/backup/mt-st {};
 
-  multitran = recurseIntoAttrs (let callPackage = newScope pkgs.multitran; in rec {
+  multitran = (let callPackage = newScope pkgs.multitran; in rec {
     multitrandata = callPackage ../tools/text/multitran/data { };
 
     libbtree = callPackage ../tools/text/multitran/libbtree { };
@@ -5401,7 +5397,7 @@ with pkgs;
 
   tmuxinator = callPackage ../tools/misc/tmuxinator { };
 
-  tmuxPlugins = recurseIntoAttrs (callPackage ../misc/tmux-plugins { });
+  tmuxPlugins = callPackage ../misc/tmux-plugins { };
 
   tmsu = callPackage ../tools/filesystems/tmsu { };
 
@@ -6251,7 +6247,7 @@ with pkgs;
 
   eql = callPackage ../development/compilers/eql {};
 
-  elmPackages = recurseIntoAttrs (callPackage ../development/compilers/elm { });
+  elmPackages = callPackage ../development/compilers/elm { };
 
   apache-flex-sdk = callPackage ../development/compilers/apache-flex-sdk { };
 
@@ -6588,7 +6584,7 @@ with pkgs;
 
   inherit (ocamlPackages.haxe) haxe_3_2 haxe_3_4;
   haxe = haxe_3_4;
-  haxePackages = recurseIntoAttrs (callPackage ./haxe-packages.nix { });
+  haxePackages = callPackage ./haxe-packages.nix { };
   inherit (haxePackages) hxcpp;
 
   hhvm = callPackage ../development/compilers/hhvm { };
@@ -6611,7 +6607,7 @@ with pkgs;
     ocamlPackages = ocaml-ng.ocamlPackages_4_06;
   };
 
-  dotnetPackages = recurseIntoAttrs (callPackage ./dotnet-packages.nix {});
+  dotnetPackages = callPackage ./dotnet-packages.nix {};
 
   glslang = callPackage ../development/compilers/glslang { };
 
@@ -6828,7 +6824,7 @@ with pkgs;
   llvm_35 = llvmPackages_35.llvm;
   llvm_34 = llvmPackages_34.llvm;
 
-  llvmPackages = recurseIntoAttrs llvmPackages_5;
+  llvmPackages = llvmPackages_5;
 
   llvmPackages_34 = callPackage ../development/compilers/llvm/3.4 ({
     isl = isl_0_12;
@@ -6899,9 +6895,7 @@ with pkgs;
 
   manticore = callPackage ../development/compilers/manticore { };
 
-  mentorToolchains = recurseIntoAttrs (
-    pkgsi686Linux.callPackage ../development/compilers/mentor {}
-  );
+  mentorToolchains = pkgsi686Linux.callPackage ../development/compilers/mentor {};
 
   mercury = callPackage ../development/compilers/mercury { };
 
@@ -6983,7 +6977,7 @@ with pkgs;
   ocaml-ng = callPackage ./ocaml-packages.nix { };
   ocaml = ocamlPackages.ocaml;
 
-  ocamlPackages = recurseIntoAttrs ocaml-ng.ocamlPackages;
+  ocamlPackages = ocaml-ng.ocamlPackages;
 
   orc = callPackage ../development/compilers/orc { };
 
@@ -7036,7 +7030,7 @@ with pkgs;
 
   defaultCrateOverrides = callPackage ../build-support/rust/default-crate-overrides.nix { };
 
-  rustPlatform = recurseIntoAttrs (makeRustPlatform rust);
+  rustPlatform = makeRustPlatform rust;
 
   makeRustPlatform = rust: lib.fix (self:
     let
@@ -7333,9 +7327,9 @@ with pkgs;
   lua5 = lua5_2_compat;
   lua = lua5;
 
-  lua51Packages = recurseIntoAttrs (callPackage ./lua-packages.nix { lua = lua5_1; });
-  lua52Packages = recurseIntoAttrs (callPackage ./lua-packages.nix { lua = lua5_2; });
-  luajitPackages = recurseIntoAttrs (callPackage ./lua-packages.nix { lua = luajit; });
+  lua51Packages = callPackage ./lua-packages.nix { lua = lua5_1; };
+  lua52Packages = callPackage ./lua-packages.nix { lua = lua5_2; };
+  luajitPackages = callPackage ./lua-packages.nix { lua = luajit; };
 
   luaPackages = lua52Packages;
 
@@ -7411,21 +7405,21 @@ with pkgs;
   php = php72;
   phpPackages = php72Packages;
 
-  php56Packages = recurseIntoAttrs (callPackage ./php-packages.nix {
+  php56Packages = callPackage ./php-packages.nix {
     php = php56;
-  });
+  };
 
-  php70Packages = recurseIntoAttrs (callPackage ./php-packages.nix {
+  php70Packages = callPackage ./php-packages.nix {
     php = php70;
-  });
+  };
 
-  php71Packages = recurseIntoAttrs (callPackage ./php-packages.nix {
+  php71Packages = callPackage ./php-packages.nix {
     php = php71;
-  });
+  };
 
-  php72Packages = recurseIntoAttrs (callPackage ./php-packages.nix {
+  php72Packages = callPackage ./php-packages.nix {
     php = php72;
-  });
+  };
 
 
   inherit (callPackages ../development/interpreters/php { })
@@ -7456,7 +7450,7 @@ with pkgs;
   pure = callPackage ../development/interpreters/pure {
     llvm = llvm_35;
   };
-  purePackages = recurseIntoAttrs (callPackage ./pure-packages.nix {});
+  purePackages = callPackage ./pure-packages.nix {};
 
   # Python interpreters. All standard library modules are included except for tkinter, which is
   # available as `pythonPackages.tkinter` and can be used as any other Python package.
@@ -7510,10 +7504,10 @@ with pkgs;
   };
 
   # Python package sets.
-  python27Packages = lib.hiPrioSet (recurseIntoAttrs python27.pkgs);
+  python27Packages = lib.hiPrioSet (python27.pkgs);
   python34Packages = python34.pkgs;
   python35Packages = python35.pkgs;
-  python36Packages = recurseIntoAttrs python36.pkgs;
+  python36Packages = python36.pkgs;
   python37Packages = python37.pkgs;
   pypyPackages = pypy.pkgs;
 
@@ -7522,7 +7516,7 @@ with pkgs;
 
   python2nix = callPackage ../tools/package-management/python2nix { };
 
-  pythonDocs = recurseIntoAttrs (callPackage ../development/interpreters/python/cpython/docs {});
+  pythonDocs = callPackage ../development/interpreters/python/cpython/docs {};
 
   pypi2nix = callPackage ../development/tools/pypi2nix {
     pythonPackages = python3Packages;
@@ -8161,7 +8155,7 @@ with pkgs;
   gnumake42 = callPackage ../development/tools/build-managers/gnumake/4.2 { };
   gnumake = gnumake42;
 
-  gnustep = recurseIntoAttrs (callPackage ../desktops/gnustep {});
+  gnustep = callPackage ../desktops/gnustep {};
 
   gob2 = callPackage ../development/tools/misc/gob2 { };
 
@@ -8738,7 +8732,7 @@ with pkgs;
 
   aspell = callPackage ../development/libraries/aspell { };
 
-  aspellDicts = recurseIntoAttrs (callPackages ../development/libraries/aspell/dictionaries.nix {});
+  aspellDicts = callPackages ../development/libraries/aspell/dictionaries.nix {};
 
   aspellWithDicts = callPackage ../development/libraries/aspell/aspell-with-dicts.nix {
     aspell = aspell.override { searchNixProfiles = false; };
@@ -9024,7 +9018,7 @@ with pkgs;
   dotconf = callPackage ../development/libraries/dotconf { };
 
   # Multi-arch "drivers" which we want to build for i686.
-  driversi686Linux = recurseIntoAttrs {
+  driversi686Linux = {
     inherit (pkgsi686Linux)
       mesa_drivers
       vaapiIntel
@@ -9435,9 +9429,9 @@ with pkgs;
 
   gsettings-qt = libsForQt5.callPackage ../development/libraries/gsettings-qt { };
 
-  gst_all_1 = recurseIntoAttrs(callPackage ../development/libraries/gstreamer {
+  gst_all_1 = callPackage ../development/libraries/gstreamer {
     callPackage = pkgs.newScope (pkgs // { libav = pkgs.ffmpeg; });
-  });
+  };
 
   gstreamer = callPackage ../development/libraries/gstreamer/legacy/gstreamer {
     bison = bison2;
@@ -9690,7 +9684,7 @@ with pkgs;
 
   hunspell = callPackage ../development/libraries/hunspell { };
 
-  hunspellDicts = recurseIntoAttrs (callPackages ../development/libraries/hunspell/dictionaries.nix {});
+  hunspellDicts = callPackages ../development/libraries/hunspell/dictionaries.nix {};
 
   hunspellWithDicts = dicts: callPackage ../development/libraries/hunspell/wrapper.nix { inherit dicts; };
 
@@ -9820,7 +9814,7 @@ with pkgs;
         inherit lib fetchurl;
       };
     in
-      recurseIntoAttrs (makeOverridable mkFrameworks attrs);
+      makeOverridable mkFrameworks attrs;
 
   keybinder = callPackage ../development/libraries/keybinder {
     automake = automake111x;
@@ -9843,7 +9837,7 @@ with pkgs;
   };
   kerberos = libkrb5; # TODO: move to aliases.nix
 
-  languageMachines = recurseIntoAttrs (import ../development/libraries/languagemachines/packages.nix { inherit callPackage; });
+  languageMachines = import ../development/libraries/languagemachines/packages.nix { inherit callPackage; };
 
   lasso = callPackage ../development/libraries/lasso { };
 
@@ -11435,7 +11429,7 @@ with pkgs;
     developerBuild = true;
   });
 
-  qt56 = recurseIntoAttrs (makeOverridable
+  qt56 = makeOverridable
     (import ../development/libraries/qt-5/5.6) {
       inherit newScope;
       inherit stdenv fetchurl makeSetupHook makeWrapper;
@@ -11445,11 +11439,11 @@ with pkgs;
       inherit libGL;
       inherit perl;
       inherit (gst_all_1) gstreamer gst-plugins-base;
-    });
+    };
 
   libsForQt56 = lib.makeScope qt56.newScope mkLibsForQt5;
 
-  qt59 = recurseIntoAttrs (makeOverridable
+  qt59 = makeOverridable
     (import ../development/libraries/qt-5/5.9) {
       inherit newScope;
       inherit stdenv fetchurl makeSetupHook makeWrapper;
@@ -11460,11 +11454,11 @@ with pkgs;
       inherit perl;
       inherit (gst_all_1) gstreamer gst-plugins-base;
       inherit (gnome3) gtk3 dconf;
-    });
+    };
 
   libsForQt59 = lib.makeScope qt59.newScope mkLibsForQt5;
 
-  qt511 = recurseIntoAttrs (makeOverridable
+  qt511 = makeOverridable
     (import ../development/libraries/qt-5/5.11) {
       inherit newScope;
       inherit stdenv fetchurl fetchFromGitHub makeSetupHook makeWrapper;
@@ -11475,9 +11469,9 @@ with pkgs;
       inherit perl;
       inherit (gst_all_1) gstreamer gst-plugins-base;
       inherit (gnome3) gtk3 dconf;
-    });
+    };
 
-  libsForQt511 = recurseIntoAttrs (lib.makeScope qt511.newScope mkLibsForQt5);
+  libsForQt511 = lib.makeScope qt511.newScope mkLibsForQt5;
 
   qt5 = qt511;
   libsForQt5 = libsForQt511;
@@ -12065,7 +12059,7 @@ with pkgs;
 
   unixODBC = callPackage ../development/libraries/unixODBC { };
 
-  unixODBCDrivers = recurseIntoAttrs (callPackages ../development/libraries/unixODBCDrivers {});
+  unixODBCDrivers = callPackages ../development/libraries/unixODBCDrivers {};
 
   ustr = callPackage ../development/libraries/ustr { };
 
@@ -12491,7 +12485,7 @@ with pkgs;
 
   ### DEVELOPMENT / JAVA MODULES
 
-  javaPackages = recurseIntoAttrs (callPackage ./java-packages.nix { });
+  javaPackages = callPackage ./java-packages.nix { };
 
   ### DEVELOPMENT / LISP MODULES
 
@@ -12516,8 +12510,8 @@ with pkgs;
     inherit clwrapper;
   };
 
-  lispPackages = recurseIntoAttrs (quicklispPackages_asdf_3_1 //
-    lispPackagesFor ((wrapLisp sbcl).override { asdf = asdf_3_1; }));
+  lispPackages = quicklispPackages_asdf_3_1 //
+    lispPackagesFor ((wrapLisp sbcl).override { asdf = asdf_3_1; });
 
   quicklispPackagesFor = clwrapper: callPackage ../development/lisp-modules/quicklisp-to-nix.nix {
     inherit clwrapper;
@@ -12532,9 +12526,9 @@ with pkgs;
 
   buildPerlPackage = callPackage ../development/perl-modules/generic perl;
 
-  perlPackages = recurseIntoAttrs (callPackage ./perl-packages.nix {
+  perlPackages = callPackage ./perl-packages.nix {
     overrides = (config.perlPackageOverrides or (p: {})) pkgs;
-  });
+  };
 
   perlXMLParser = perlPackages.XMLParser;
 
@@ -12698,7 +12692,7 @@ with pkgs;
       libmaa = callPackage ../servers/dict/libmaa.nix {};
   };
 
-  dictdDBs = recurseIntoAttrs (callPackages ../servers/dict/dictd-db.nix {});
+  dictdDBs = callPackages ../servers/dict/dictd-db.nix {};
 
   dictDBCollector = callPackage ../servers/dict/dictd-db-collector.nix {};
 
@@ -13325,7 +13319,7 @@ with pkgs;
     inherit (darwin.apple_sdk.libs) Xplugin;
   };
 
-  xorg = recurseIntoAttrs (lib.callPackagesWith pkgs ../servers/x11/xorg {
+  xorg = lib.callPackagesWith pkgs ../servers/x11/xorg {
     inherit clangStdenv fetchurl fetchgit fetchpatch stdenv intltool freetype fontconfig
       libxslt expat libpng zlib perl mesa_drivers spice-protocol libunwind
       dbus libuuid openssl gperf m4 libevdev tradcpp libinput mcpp makeWrapper autoreconfHook
@@ -13339,7 +13333,7 @@ with pkgs;
     libdrm = if stdenv.isLinux then libdrm else null;
     abiCompat = config.xorg.abiCompat # `config` because we have no `xorg.override`
       or (if stdenv.isDarwin then "1.18" else null); # 1.19 needs fixing on Darwin
-  } // { inherit xlibsWrapper; } );
+  } // { inherit xlibsWrapper; };
 
   xwayland = callPackage ../servers/x11/xorg/xwayland.nix { };
 
@@ -13349,7 +13343,7 @@ with pkgs;
 
   youtrack = callPackage ../servers/jetbrains/youtrack.nix { };
 
-  zabbix = recurseIntoAttrs (callPackages ../servers/monitoring/zabbix {});
+  zabbix = callPackages ../servers/monitoring/zabbix {};
 
   zabbix20 = callPackage ../servers/monitoring/zabbix/2.0.nix { };
   zabbix22 = callPackage ../servers/monitoring/zabbix/2.2.nix { };
@@ -13592,9 +13586,9 @@ with pkgs;
   nmon = callPackage ../os-specific/linux/nmon { };
 
   # GNU/Hurd core packages.
-  gnu = recurseIntoAttrs (callPackage ../os-specific/gnu {
+  gnu = callPackage ../os-specific/gnu {
     inherit platform;
-  });
+  };
 
   hwdata = callPackage ../os-specific/linux/hwdata { };
 
@@ -13996,20 +13990,20 @@ with pkgs;
   linuxPackages_beagleboard = linuxPackagesFor pkgs.linux_beagleboard;
   linuxPackages_mptcp = linuxPackagesFor pkgs.linux_mptcp;
   linuxPackages_rpi = linuxPackagesFor pkgs.linux_rpi;
-  linuxPackages_4_4 = recurseIntoAttrs (linuxPackagesFor pkgs.linux_4_4);
-  linuxPackages_4_9 = recurseIntoAttrs (linuxPackagesFor pkgs.linux_4_9);
-  linuxPackages_4_14 = recurseIntoAttrs (linuxPackagesFor pkgs.linux_4_14);
-  linuxPackages_4_17 = recurseIntoAttrs (linuxPackagesFor pkgs.linux_4_17);
+  linuxPackages_4_4 = linuxPackagesFor pkgs.linux_4_4;
+  linuxPackages_4_9 = linuxPackagesFor pkgs.linux_4_9;
+  linuxPackages_4_14 = linuxPackagesFor pkgs.linux_4_14;
+  linuxPackages_4_17 = linuxPackagesFor pkgs.linux_4_17;
   # Don't forget to update linuxPackages_latest!
 
   # Intentionally lacks recurseIntoAttrs, as -rc kernels will quite likely break out-of-tree modules and cause failed Hydra builds.
   linuxPackages_testing = linuxPackagesFor pkgs.linux_testing;
 
   linuxPackages_custom = { version, src, configfile, allowImportFromDerivation ? true }:
-    recurseIntoAttrs (linuxPackagesFor (pkgs.linuxManualConfig {
+    linuxPackagesFor (pkgs.linuxManualConfig {
       inherit version src configfile stdenv allowImportFromDerivation;
       inherit (stdenv) hostPlatform;
-    }));
+    });
 
   # This serves as a test for linuxPackages_custom
   linuxPackages_custom_tinyconfig_kernel = let
@@ -14025,12 +14019,12 @@ with pkgs;
     in tinyLinuxPackages.kernel;
 
   # Build a kernel with bcachefs module
-  linuxPackages_testing_bcachefs = recurseIntoAttrs (linuxPackagesFor pkgs.linux_testing_bcachefs);
+  linuxPackages_testing_bcachefs = linuxPackagesFor pkgs.linux_testing_bcachefs;
 
   # Build a kernel for Xen dom0
-  linuxPackages_xen_dom0 = recurseIntoAttrs (linuxPackagesFor (pkgs.linux.override { features.xen_dom0=true; }));
+  linuxPackages_xen_dom0 = linuxPackagesFor (pkgs.linux.override { features.xen_dom0=true; });
 
-  linuxPackages_latest_xen_dom0 = recurseIntoAttrs (linuxPackagesFor (pkgs.linux_latest.override { features.xen_dom0=true; }));
+  linuxPackages_latest_xen_dom0 = linuxPackagesFor (pkgs.linux_latest.override { features.xen_dom0=true; });
 
   # Hardened linux
   hardenedLinuxPackagesFor = kernel: linuxPackagesFor (kernel.override {
@@ -14040,25 +14034,25 @@ with pkgs;
     };
   });
 
-  linuxPackages_hardened = recurseIntoAttrs (hardenedLinuxPackagesFor pkgs.linux);
+  linuxPackages_hardened = hardenedLinuxPackagesFor pkgs.linux;
   linux_hardened = linuxPackages_hardened.kernel;
 
-  linuxPackages_latest_hardened = recurseIntoAttrs (hardenedLinuxPackagesFor pkgs.linux_latest);
+  linuxPackages_latest_hardened = hardenedLinuxPackagesFor pkgs.linux_latest;
   linux_latest_hardened = linuxPackages_latest_hardened.kernel;
 
-  linuxPackages_xen_dom0_hardened = recurseIntoAttrs (hardenedLinuxPackagesFor (pkgs.linux.override { features.xen_dom0=true; }));
+  linuxPackages_xen_dom0_hardened = hardenedLinuxPackagesFor (pkgs.linux.override { features.xen_dom0=true; });
 
-  linuxPackages_latest_xen_dom0_hardened = recurseIntoAttrs (hardenedLinuxPackagesFor (pkgs.linux_latest.override { features.xen_dom0=true; }));
+  linuxPackages_latest_xen_dom0_hardened = hardenedLinuxPackagesFor (pkgs.linux_latest.override { features.xen_dom0=true; });
 
-  linuxPackages_copperhead_lts = recurseIntoAttrs (hardenedLinuxPackagesFor pkgs.linux_copperhead_lts);
+  linuxPackages_copperhead_lts = hardenedLinuxPackagesFor pkgs.linux_copperhead_lts;
 
   # Samus kernels
-  linuxPackages_samus_4_12 = recurseIntoAttrs (linuxPackagesFor pkgs.linux_samus_4_12);
+  linuxPackages_samus_4_12 = linuxPackagesFor pkgs.linux_samus_4_12;
   linuxPackages_samus_latest = linuxPackages_samus_4_12;
   linux_samus_latest = linuxPackages_samus_latest.kernel;
 
   # Hardkernel (Odroid) kernels.
-  linuxPackages_hardkernel_4_14 = recurseIntoAttrs (linuxPackagesFor pkgs.linux_hardkernel_4_14);
+  linuxPackages_hardkernel_4_14 = linuxPackagesFor pkgs.linux_hardkernel_4_14;
   linuxPackages_hardkernel_latest = linuxPackages_hardkernel_4_14;
   linux_hardkernel_latest = linuxPackages_hardkernel_latest.kernel;
 
@@ -14811,7 +14805,7 @@ with pkgs;
   # lohit-fonts.kannada lohit-fonts.malayalam lohit-fonts.marathi lohit-fonts.nepali lohit-fonts.odia
   # lohit-fonts.tamil-classical lohit-fonts.tamil lohit-fonts.telugu
   # lohit-fonts.kashmiri lohit-fonts.konkani lohit-fonts.maithili lohit-fonts.sindhi
-  lohit-fonts = recurseIntoAttrs ( callPackages ../data/fonts/lohit-fonts { } );
+  lohit-fonts = callPackages ../data/fonts/lohit-fonts { };
 
   maia-icon-theme = callPackage ../data/icons/maia-icon-theme { };
 
@@ -15210,7 +15204,7 @@ with pkgs;
 
   schismtracker = callPackage ../applications/audio/schismtracker { };
 
-  altcoins = recurseIntoAttrs ( callPackage ../applications/altcoins { } );
+  altcoins = callPackage ../applications/altcoins { };
 
   bitcoin = altcoins.bitcoin;
   clightning = altcoins.clightning;
@@ -15334,8 +15328,7 @@ with pkgs;
 
   bitmeter = callPackage ../applications/audio/bitmeter { };
 
-  bitscope = recurseIntoAttrs
-    (callPackage ../applications/science/electronics/bitscope/packages.nix { });
+  bitscope = callPackage ../applications/science/electronics/bitscope/packages.nix { };
 
   bitwig-studio1 =  callPackage ../applications/audio/bitwig-studio/bitwig-studio1.nix {
     inherit (gnome2) zenity;
@@ -15714,9 +15707,9 @@ with pkgs;
 
   eaglemode = callPackage ../applications/misc/eaglemode { };
 
-  eclipses = recurseIntoAttrs (callPackage ../applications/editors/eclipse {
+  eclipses = callPackage ../applications/editors/eclipse {
     jdk = jdk10;
-  });
+  };
 
   ecs-agent = callPackage ../applications/virtualization/ecs-agent { };
 
@@ -16200,7 +16193,7 @@ with pkgs;
 
   filezilla = callPackage ../applications/networking/ftp/filezilla { };
 
-  firefoxPackages = recurseIntoAttrs (callPackage ../applications/networking/browsers/firefox/packages.nix {
+  firefoxPackages = callPackage ../applications/networking/browsers/firefox/packages.nix {
     callPackage = pkgs.newScope {
       inherit (gnome2) libIDL;
       libpng = libpng_apng;
@@ -16208,7 +16201,7 @@ with pkgs;
       gnused = gnused_422;
       icu = icu59;
     };
-  });
+  };
 
   firefox-unwrapped = firefoxPackages.firefox;
   firefox-esr-52-unwrapped = firefoxPackages.firefox-esr-52;
@@ -16349,13 +16342,13 @@ with pkgs;
     plugins = null; # All packaged plugins enabled, if not explicit plugin list supplied
   };
 
-  gimpPlugins = recurseIntoAttrs (callPackage ../applications/graphics/gimp/plugins {});
+  gimpPlugins = callPackage ../applications/graphics/gimp/plugins {};
 
   girara = callPackage ../applications/misc/girara {
     gtk = gtk3;
   };
 
-  gitAndTools = recurseIntoAttrs (callPackage ../applications/version-management/git-and-tools {});
+  gitAndTools = callPackage ../applications/version-management/git-and-tools {};
 
   inherit (gitAndTools) git gitFull gitSVN git-cola svn2git git-radar git-secret git-secrets transcrypt git-crypt;
 
@@ -16412,12 +16405,12 @@ with pkgs;
     libart = pkgs.gnome2.libart_lgpl;
   };
 
-  jetbrains = (recurseIntoAttrs (callPackages ../applications/editors/jetbrains {
+  jetbrains = (callPackages ../applications/editors/jetbrains {
     jdk = jetbrains.jdk;
     androidsdk = androidsdk_extras;
   }) // {
     jdk = callPackage ../development/compilers/jetbrains-jdk {  };
-  });
+  };
 
   libquvi = callPackage ../applications/video/quvi/library.nix { };
 
@@ -16871,13 +16864,13 @@ with pkgs;
     let
       mkApplications = import ../applications/kde;
       attrs = {
-        inherit stdenv lib libsForQt5 fetchurl recurseIntoAttrs;
+        inherit stdenv lib libsForQt5 fetchurl;
         inherit plasma5;
         inherit attica phonon;
         inherit okteta;
       };
     in
-      recurseIntoAttrs (makeOverridable mkApplications attrs);
+      makeOverridable mkApplications attrs;
 
   inherit (kdeApplications)
     akonadi akregator ark dolphin ffmpegthumbs filelight gwenview k3b
@@ -17829,7 +17822,7 @@ with pkgs;
     gtksharp = gtk-sharp-2_0;
   };
 
-  plover = recurseIntoAttrs (callPackage ../applications/misc/plover { });
+  plover = callPackage ../applications/misc/plover { };
 
   plugin-torture = callPackage ../applications/audio/plugin-torture { };
 
@@ -18259,11 +18252,10 @@ with pkgs;
 
   linuxstopmotion = callPackage ../applications/video/linuxstopmotion { };
 
-  sweethome3d = recurseIntoAttrs (  (callPackage ../applications/misc/sweethome3d { })
-                                 // (callPackage ../applications/misc/sweethome3d/editors.nix {
-                                      sweethome3dApp = sweethome3d.application;
-                                    })
-                                 );
+  sweethome3d = callPackage ../applications/misc/sweethome3d { }
+              // (callPackage ../applications/misc/sweethome3d/editors.nix {
+                    sweethome3dApp = sweethome3d.application;
+                  });
 
   swingsane = callPackage ../applications/graphics/swingsane { };
 
@@ -18328,7 +18320,7 @@ with pkgs;
 
   smartgithg = callPackage ../applications/version-management/smartgithg { };
 
-  slimThemes = recurseIntoAttrs (callPackage ../applications/display-managers/slim/themes.nix {});
+  slimThemes = callPackage ../applications/display-managers/slim/themes.nix {};
 
   smartdeblur = callPackage ../applications/graphics/smartdeblur { };
 
@@ -18399,7 +18391,7 @@ with pkgs;
 
   sublime = callPackage ../applications/editors/sublime/2 { };
 
-  sublime3Packages = recurseIntoAttrs (callPackage ../applications/editors/sublime/3/packages.nix { });
+  sublime3Packages = callPackage ../applications/editors/sublime/3/packages.nix { };
 
   sublime3 = sublime3Packages.sublime3;
 
@@ -18593,9 +18585,9 @@ with pkgs;
 
   topydo = callPackage ../applications/misc/topydo {};
 
-  torchPackages = recurseIntoAttrs ( callPackage ../applications/science/machine-learning/torch {
+  torchPackages = callPackage ../applications/science/machine-learning/torch {
     lua = luajit ;
-  } );
+  };
 
   torch-repl = lib.setName "torch-repl" torchPackages.trepl;
 
@@ -18850,7 +18842,7 @@ with pkgs;
 
   vscode-utils = callPackage ../misc/vscode-extensions/vscode-utils.nix {};
 
-  vscode-extensions = recurseIntoAttrs (callPackage ../misc/vscode-extensions {});
+  vscode-extensions = callPackage ../misc/vscode-extensions {};
 
   vue = callPackage ../applications/misc/vue { };
 
@@ -19098,7 +19090,7 @@ with pkgs;
 
   kodiPlain = callPackage ../applications/video/kodi { };
 
-  kodiPlugins = recurseIntoAttrs (callPackage ../applications/video/kodi/plugins.nix {});
+  kodiPlugins = callPackage ../applications/video/kodi/plugins.nix {};
 
   kodi = wrapKodi {
     kodi = kodiPlain;
@@ -19142,7 +19134,7 @@ with pkgs;
 
   xdotool = callPackage ../tools/X11/xdotool { };
 
-  xenPackages = recurseIntoAttrs (callPackage ../applications/virtualization/xen/packages.nix {});
+  xenPackages = callPackage ../applications/virtualization/xen/packages.nix {};
 
   xen = xenPackages.xen-vanilla;
   xen-slim = xenPackages.xen-slim;
@@ -19495,7 +19487,7 @@ with pkgs;
 
   duckmarines = callPackage ../games/duckmarines { love = love_0_9; };
 
-  dwarf-fortress-packages = recurseIntoAttrs (callPackage ../games/dwarf-fortress { });
+  dwarf-fortress-packages = callPackage ../games/dwarf-fortress { };
 
   dwarf-fortress = dwarf-fortress-packages.dwarf-fortress;
 
@@ -20007,7 +19999,7 @@ with pkgs;
 
   ue4 = callPackage ../games/ue4 { };
 
-  ue4demos = recurseIntoAttrs (callPackage ../games/ue4demos { });
+  ue4demos = callPackage ../games/ue4demos { };
 
   ut2004Packages = callPackage ../games/ut2004 { };
 
@@ -20126,16 +20118,16 @@ with pkgs;
 
   clearlooks-phenix = callPackage ../misc/themes/clearlooks-phenix { };
 
-  deepin = recurseIntoAttrs (import ../desktops/deepin {
+  deepin = import ../desktops/deepin {
     inherit pkgs libsForQt5;
     inherit (lib) makeScope;
-  });
+  };
 
-  enlightenment = recurseIntoAttrs (callPackage ../desktops/enlightenment {
+  enlightenment = callPackage ../desktops/enlightenment {
     callPackage = newScope pkgs.enlightenment;
-  });
+  };
 
-  gnome2 = recurseIntoAttrs (callPackage ../desktops/gnome-2 {
+  gnome2 = callPackage ../desktops/gnome-2 {
     callPackage = pkgs.newScope pkgs.gnome2;
     self = pkgs.gnome2;
   } // {
@@ -20148,11 +20140,11 @@ with pkgs;
 
     gtk = self.gtk2;
     gtkmm = self.gtkmm2;
-  });
+  };
 
-  gnome3 = recurseIntoAttrs (callPackage ../desktops/gnome-3 { });
+  gnome3 = callPackage ../desktops/gnome-3 { };
 
-  gnomeExtensions = recurseIntoAttrs {
+  gnomeExtensions = {
     appindicator = callPackage ../desktops/gnome-3/extensions/appindicator { };
     battery-status = callPackage ../desktops/gnome-3/extensions/battery-status { };
     caffeine = callPackage ../desktops/gnome-3/extensions/caffeine { };
@@ -20177,16 +20169,16 @@ with pkgs;
 
   lumina = libsForQt5.callPackage ../desktops/lumina { };
 
-  lxqt = recurseIntoAttrs (import ../desktops/lxqt {
+  lxqt = import ../desktops/lxqt {
     inherit pkgs libsForQt5 fetchFromGitHub;
     inherit (lib) makeScope;
-  });
+  };
 
-  mate = recurseIntoAttrs (callPackage ../desktops/mate { });
+  mate = callPackage ../desktops/mate { };
 
   maxx = callPackage ../desktops/maxx { };
 
-  pantheon = recurseIntoAttrs rec {
+  pantheon = rec {
     callPackage = newScope pkgs.pantheon;
     pantheon-terminal = callPackage ../desktops/pantheon/apps/pantheon-terminal { };
   };
@@ -20236,8 +20228,8 @@ with pkgs;
   xfce = xfce4-12;
   xfceUnstable = xfce4-13;
 
-  xfce4-12 = recurseIntoAttrs (callPackage ../desktops/xfce { });
-  xfce4-13 = recurseIntoAttrs (callPackage ../desktops/xfce4-13 { });
+  xfce4-12 = callPackage ../desktops/xfce { };
+  xfce4-13 = callPackage ../desktops/xfce4-13 { };
 
   xrandr-invert-colors = callPackage ../applications/misc/xrandr-invert-colors { };
 
@@ -20251,7 +20243,7 @@ with pkgs;
         inherit (gnome3) gconf gsettings-desktop-schemas;
       };
     in
-      recurseIntoAttrs (makeOverridable mkPlasma5 attrs);
+      makeOverridable mkPlasma5 attrs;
 
   inherit (kdeFrameworks) kded kinit frameworkintegration;
 
@@ -21483,9 +21475,9 @@ with pkgs;
 
   retroarch = wrapRetroArch { retroarch = retroarchBare; };
 
-  libretro = recurseIntoAttrs (callPackage ../misc/emulators/retroarch/cores.nix {
+  libretro = callPackage ../misc/emulators/retroarch/cores.nix {
     retroarch = retroarchBare;
-  });
+  };
 
   retrofe = callPackage ../misc/emulators/retrofe { };
 
@@ -21640,8 +21632,7 @@ with pkgs;
   texFunctions = callPackage ../tools/typesetting/tex/nix pkgs;
 
   # TeX Live; see http://nixos.org/nixpkgs/manual/#sec-language-texlive
-  texlive = recurseIntoAttrs
-    (callPackage ../tools/typesetting/tex/texlive { });
+  texlive = callPackage ../tools/typesetting/tex/texlive { };
 
   ib-tws = callPackage ../applications/office/ib/tws { jdk=oraclejdk8; };
 
@@ -21694,10 +21685,10 @@ with pkgs;
 
   vimUtils = callPackage ../misc/vim-plugins/vim-utils.nix { };
 
-  vimPlugins = recurseIntoAttrs (callPackage ../misc/vim-plugins {
+  vimPlugins = callPackage ../misc/vim-plugins {
     inherit (darwin.apple_sdk.frameworks) Cocoa CoreFoundation CoreServices;
     llvmPackages = llvmPackages_39;
-  });
+  };
 
   vimprobable2-unwrapped = callPackage ../applications/networking/browsers/vimprobable2 {
     webkit = webkitgtk24x-gtk2;
@@ -21733,8 +21724,8 @@ with pkgs;
       minimal base full stable unstable staging;
   });
 
-  winePackages = recurseIntoAttrs (winePackagesFor (config.wine.build or "wine32"));
-  wineWowPackages = recurseIntoAttrs (winePackagesFor "wineWow");
+  winePackages = winePackagesFor (config.wine.build or "wine32");
+  wineWowPackages = winePackagesFor "wineWow";
 
   wine = winePackages.full;
 
@@ -21841,9 +21832,7 @@ with pkgs;
 
   znc = callPackage ../applications/networking/znc { };
 
-  zncModules = recurseIntoAttrs (
-    callPackage ../applications/networking/znc/modules.nix { }
-  );
+  zncModules = callPackage ../applications/networking/znc/modules.nix { };
 
   zsnes = pkgsi686Linux.callPackage ../misc/emulators/zsnes { };
 
@@ -21980,14 +21969,14 @@ with pkgs;
   apeClex = callPackage ../applications/misc/ape/apeclex.nix { };
 
   # Unix tools
-  unixtools = recurseIntoAttrs (callPackages ./unix-tools.nix { });
+  unixtools = callPackages ./unix-tools.nix { };
   inherit (unixtools) hexdump ps logger eject umount
                       mount wall hostname more sysctl getconf
                       getent locale killall xxd;
 
   fts = if hostPlatform.isMusl then netbsd.fts else null;
 
-  inherit (recurseIntoAttrs (callPackages ../os-specific/bsd { }))
+  inherit (callPackages ../os-specific/bsd { })
           netbsd;
 
   yrd = callPackage ../tools/networking/yrd { };
diff --git a/pkgs/top-level/recurse.nix b/pkgs/top-level/recurse.nix
new file mode 100644
index 000000000000..20d7c576b362
--- /dev/null
+++ b/pkgs/top-level/recurse.nix
@@ -0,0 +1,108 @@
+self: super: let
+  inherit (super) recurseIntoAttrs;
+in {
+
+  altcoins = recurseIntoAttrs super.altcoins;
+  aspellDicts = recurseIntoAttrs super.aspellDicts;
+  bitscope = recurseIntoAttrs super.bitscope;
+  deepin = recurseIntoAttrs super.deepin;
+  dictdDBs = recurseIntoAttrs super.dictdDBs;
+  dotnetPackages = recurseIntoAttrs super.dotnetPackages;
+  driversi686Linux = recurseIntoAttrs super.driversi686Linux;
+  dwarf-fortress-packages = recurseIntoAttrs super.dwarf-fortress-packages;
+  eclipses = recurseIntoAttrs super.eclipses;
+  elasticsearchPlugins = recurseIntoAttrs super.elasticsearchPlugins;
+  elmPackages = recurseIntoAttrs super.elmPackages;
+  emscriptenPackages = recurseIntoAttrs super.emscriptenPackages;
+  enlightenment = recurseIntoAttrs super.enlightenment;
+  fcitx-engines = recurseIntoAttrs super.fcitx-engines;
+  firefoxPackages = recurseIntoAttrs super.firefoxPackages;
+  gazeboSimulator = recurseIntoAttrs super.gazeboSimulator;
+  gimpPlugins = recurseIntoAttrs super.gimpPlugins;
+  gitAndTools = recurseIntoAttrs super.gitAndTools;
+  gnome2 = recurseIntoAttrs super.gnome2;
+  gnome3 = recurseIntoAttrs super.gnome3;
+  gnomeExtensions = recurseIntoAttrs super.gnomeExtensions;
+  gnu = recurseIntoAttrs super.gnu;
+  gnustep = recurseIntoAttrs super.gnustep;
+  graylogPlugins = recurseIntoAttrs super.graylogPlugins;
+  gst_all_1 = recurseIntoAttrs super.gst_all_1;
+  haxePackages = recurseIntoAttrs super.haxePackages;
+  hunspellDicts = recurseIntoAttrs super.hunspellDicts;
+  ibus-engines = recurseIntoAttrs super.ibus-engines;
+  ignitino = recurseIntoAttrs super.ignition;
+  javaPackages = recurseIntoAttrs super.javaPackages;
+  jetbrains = recurseIntoAttrs super.jetbrains;
+  kdeApplications = recurseIntoAttrs super.kdeApplications;
+  kdeFrameworks = recurseIntoAttrs super.kdeFrameworks;
+  kodiPlugins = recurseIntoAttrs super.kodiPlugins;
+  languageMachines = recurseIntoAttrs super.languageMachines;
+  libretro = recurseIntoAttrs super.libretro;
+  libsForQt511 = recurseIntoAttrs super.libsForQt511;
+  linuxPackages_4_14 = recurseIntoAttrs super.linuxPackages_4_14;
+  linuxPackages_4_17 = recurseIntoAttrs super.linuxPackages_4_17;
+  linuxPackages_4_4 = recurseIntoAttrs super.linuxPackages_4_4;
+  linuxPackages_4_9 = recurseIntoAttrs super.linuxPackages_4_9;
+  linuxPackages_copperhead_lts = recurseIntoAttrs super.linuxPackages_copperhead_lts;
+  linuxPackages_custom_tinyconfig_kernel = recurseIntoAttrs super.linuxPackages_custom_tinyconfig_kernel;
+  linuxPackages_hardened = recurseIntoAttrs super.linuxPackages_hardened;
+  linuxPackages_hardkernel_4_14 = recurseIntoAttrs super.linuxPackages_hardkernel_4_14;
+  linuxPackages_latest_hardened = recurseIntoAttrs super.linuxPackages_latest_hardened;
+  linuxPackages_latest_xen_dom0 = recurseIntoAttrs super.linuxPackages_latest_xen_dom0;
+  linuxPackages_latest_xen_dom0_hardened = recurseIntoAttrs super.linuxPackages_latest_xen_dom0_hardened;
+  linuxPackages_samus_4_12 = recurseIntoAttrs super.linuxPackages_samus_4_12;
+  linuxPackages_testing_bcachefs = recurseIntoAttrs super.linuxPackages_testing_bcachefs;
+  linuxPackages_xen_dom0 = recurseIntoAttrs super.linuxPackages_xen_dom0;
+  linuxPackages_xen_dom0_hardened = recurseIntoAttrs super.linuxPackages_xen_dom0_hardened;
+  lispPackages = recurseIntoAttrs super.lispPackages;
+  llvmPackages = recurseIntoAttrs super.llvmPackages_5;
+  lohit-fonts = recurseIntoAttrs super.lohit-fonts;
+  lua51Packages = recurseIntoAttrs super.lua51Packages;
+  lua52Packages = recurseIntoAttrs super.lua52Packages;
+  luajitPackages = recurseIntoAttrs super.luajitPackages;
+  lxqt = recurseIntoAttrs super.lxqt;
+  mate = recurseIntoAttrs super.mate;
+  mentorToolchains = recurseIntoAttrs super.mentorToolchains;
+  multitran = recurseIntoAttrs super.multitran;
+  netbsd = recurseIntoAttrs super.netbsd;
+  netsurf = recurseIntoAttrs super.netsurf;
+  ocamlPackages = recurseIntoAttrs super.ocaml-ng.ocamlPackages;
+  pantheon = recurseIntoAttrs super.pantheon;
+  passExtensions = recurseIntoAttrs super.passExtensions;
+  perlPackages = recurseIntoAttrs super.perlPackages;
+  php56Packages = recurseIntoAttrs super.php56Packages;
+  php70Packages = recurseIntoAttrs super.php70Packages;
+  php71Packages = recurseIntoAttrs super.php71Packages;
+  php72Packages = recurseIntoAttrs super.php72Packages;
+  plasma5 = recurseIntoAttrs super.plasma5;
+  plover = recurseIntoAttrs super.plover;
+  purePackages = recurseIntoAttrs super.purePackages;
+  python27Packages = recurseIntoAttrs super.python27Packages;
+  python36Packages = recurseIntoAttrs super.python36Packages;
+  pythonDocs = recurseIntoAttrs super.pythonDocs;
+  qt511 = recurseIntoAttrs super.qt511;
+  qt56 = recurseIntoAttrs super.qt56;
+  qt59 = recurseIntoAttrs super.qt59;
+  rustPlatform = recurseIntoAttrs super.rustPlatform;
+  slimThemes = recurseIntoAttrs super.slimThemes;
+  sublime3Packages = recurseIntoAttrs super.sublime3Packages;
+  sweethome3d = recurseIntoAttrs super.sweethome3d;
+  tests = recurseIntoAttrs super.tests;
+  texlive = recurseIntoAttrs super.texlive;
+  tmuxPlugins = recurseIntoAttrs super.tmuxPlugins;
+  torchPackages = recurseIntoAttrs super.torchPackages;
+  ue4demos = recurseIntoAttrs super.ue4demos;
+  unixODBCDrivers = recurseIntoAttrs super.unixODBCDrivers;
+  unixtools = recurseIntoAttrs super.unixtools;
+  vimPlugins = recurseIntoAttrs super.vimPlugins;
+  vscode-extensions = recurseIntoAttrs super.vscode-extensions;
+  webos = recurseIntoAttrs super.webos;
+  winePackages = recurseIntoAttrs super.winePackages;
+  wineWowPackages = recurseIntoAttrs super.wineWowPackages;
+  xenPackages = recurseIntoAttrs super.xenPackages;
+  xfce4-12 = recurseIntoAttrs super.xfce4-12;
+  xfce4-13 = recurseIntoAttrs super.xfce4-13;
+  xorg = recurseIntoAttrs super.xorg;
+  zabbix = recurseIntoAttrs super.zabbix;
+  zncModules = recurseIntoAttrs super.zncModules;
+}
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 5b802aea0758..a195bf6e3947 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -159,6 +159,10 @@ let
     };
   };
 
+  # Recurse into attrs definitions for all-packages.nix
+  recurse = self: super: if (config.dontRecurse or false) then {}
+                         else import ./recurse.nix self super;
+
   # The complete chain of package set builders, applied from top to bottom.
   # stdenvOverlays must be last as it brings package forward from the
   # previous bootstrapping phases which have already been overlayed.
@@ -169,6 +173,7 @@ let
     trivialBuilders
     splice
     allPackages
+    recurse
     otherPackageSets
     aliases
     configOverrides
