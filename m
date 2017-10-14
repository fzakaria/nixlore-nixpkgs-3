From: "Stefan Siegl" <stesie@brokenpipe.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] v8_6_x: support darwin platform
Date: Sat, 14 Oct 2017 19:53:56 +0000
Message-ID: <30419.patch.a322afcb90f2@nixpkgs.nixlore.dev>
In-Reply-To: <30419@nixpkgs.nixlore.dev>
References: <30419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30419/commits/a322afcb90f2b4050da4448bef9d3a416fdbab78
X-GitHub-Login: stesie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/v8/6_x.nix         |  21 +++-
 .../libraries/v8/no-xcode-gn.patch            | 119 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   1 +
 3 files changed, 136 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/libraries/v8/no-xcode-gn.patch

diff --git a/pkgs/development/libraries/v8/6_x.nix b/pkgs/development/libraries/v8/6_x.nix
index 26f4a168c601..298e97034df9 100644
--- a/pkgs/development/libraries/v8/6_x.nix
+++ b/pkgs/development/libraries/v8/6_x.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchgit, fetchFromGitHub, gn, ninja, python, glib, pkgconfig
+{ stdenv, lib, fetchgit, fetchFromGitHub, gn, libtool, ninja, python, glib, pkgconfig
 , doCheck ? false
 , snapshot ? true
 }:
@@ -11,6 +11,9 @@ let
          else if stdenv.is64bit
               then"x64"
               else "ia32";
+
+  librarySuffix = stdenv.hostPlatform.extensions.sharedLibrary;
+
   git_url = "https://chromium.googlesource.com";
 
   deps = {
@@ -116,6 +119,14 @@ stdenv.mkDerivation rec {
   '';
 
   prePatch = ''
+    chmod u+w -R .
+  '';
+
+  patches = stdenv.lib.optionals stdenv.isDarwin [
+    ./no-xcode-gn.patch
+  ];
+
+  postPatch = ''
     # use our gn, not the bundled one
     sed -i -e 's#gn_path = .*#gn_path = "${gn}/bin/gn"#' tools/mb/mb.py
 
@@ -123,7 +134,6 @@ stdenv.mkDerivation rec {
     if [ "$doCheck" = "" ]; then sed -i -e '/"test:gn_all",/d' BUILD.gn; fi
 
     # disable sysroot usage
-    chmod u+w build/config build/config/sysroot.gni
     sed -i build/config/sysroot.gni \
         -e '/use_sysroot =/ { s#\(use_sysroot =\).*#\1 false#; :a  n; /current_cpu/ { s/^/#/; ba };  }'
 
@@ -141,7 +151,7 @@ stdenv.mkDerivation rec {
   '';
 
   nativeBuildInputs = [ gn ninja pkgconfig ];
-  buildInputs = [ python glib ];
+  buildInputs = [ python glib ] ++ stdenv.lib.optionals stdenv.isDarwin [ libtool ];
 
   buildPhase = ''
     ninja -C out.gn/${arch}.release/
@@ -153,7 +163,8 @@ stdenv.mkDerivation rec {
     install -vD out.gn/${arch}.release/d8 "$out/bin/d8"
     install -vD out.gn/${arch}.release/mksnapshot "$out/bin/mksnapshot"
     mkdir -p "$out/lib"
-    for f in libicui18n.so libicuuc.so libv8_libbase.so libv8_libplatform.so libv8.so; do
+    for f in libicui18n${librarySuffix} libicuuc${librarySuffix} libv8_libbase${librarySuffix} \
+             libv8_libplatform${librarySuffix} libv8${librarySuffix}; do
         install -vD out.gn/${arch}.release/$f "$out/lib/$f"
     done
     install -vD out.gn/${arch}.release/icudtl.dat "$out/lib/icudtl.dat"
@@ -165,7 +176,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Google's open source JavaScript engine";
     maintainers = with maintainers; [ cstrahan proglodyte ];
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
     license = licenses.bsd3;
   };
 }
diff --git a/pkgs/development/libraries/v8/no-xcode-gn.patch b/pkgs/development/libraries/v8/no-xcode-gn.patch
new file mode 100644
index 000000000000..ed2976c1f0cd
--- /dev/null
+++ b/pkgs/development/libraries/v8/no-xcode-gn.patch
@@ -0,0 +1,119 @@
+diff -ur nix-build-v8-6.2.414.27.drv-0/build/config/compiler/BUILD.gn nix-build-v8-6.2.414.27.drv-1/v8-6.2.414.27-src/build/config/compiler/BUILD.gn
+--- nix-build-v8-6.2.414.27.drv-0/build/config/compiler/BUILD.gn	2017-10-13 22:30:19.000000000 +0200
++++ nix-build-v8-6.2.414.27.drv-1/build/config/compiler/BUILD.gn	2017-10-14 13:21:38.000000000 +0200
+@@ -1233,6 +1233,8 @@
+       ]
+     }
+   }
++
++  cflags += [ "-Wno-unknown-warning-option" ]
+ }
+ 
+ # chromium_code ---------------------------------------------------------------
+diff -ur nix-build-v8-6.2.414.27.drv-0/build/config/mac/BUILD.gn nix-build-v8-6.2.414.27.drv-1/v8-6.2.414.27-src/build/config/mac/BUILD.gn
+--- nix-build-v8-6.2.414.27.drv-0/build/config/mac/BUILD.gn	2017-10-13 22:30:19.000000000 +0200
++++ nix-build-v8-6.2.414.27.drv-1/build/config/mac/BUILD.gn	2017-10-14 12:31:04.000000000 +0200
+@@ -3,7 +3,6 @@
+ # found in the LICENSE file.
+ 
+ import("//build/config/sysroot.gni")
+-import("//build/config/mac/mac_sdk.gni")
+ import("//build/config/mac/symbols.gni")
+ 
+ # This is included by reference in the //build/config/compiler config that
+@@ -25,11 +24,6 @@
+     ]
+   }
+ 
+-  # This is here so that all files get recompiled after an Xcode update.
+-  # (defines are passed via the command line, and build system rebuild things
+-  # when their commandline changes). Nothing should ever read this define.
+-  defines = [ "CR_XCODE_VERSION=$xcode_version" ]
+-
+   asmflags = common_mac_flags
+   cflags = common_mac_flags
+ 
+@@ -52,16 +46,6 @@
+ # that is Mac-only. Please see that target for advice on what should go in
+ # :runtime_library vs. :compiler.
+ config("runtime_library") {
+-  common_flags = [
+-    "-isysroot",
+-    rebase_path(sysroot, root_build_dir),
+-    "-mmacosx-version-min=$mac_deployment_target",
+-  ]
+-
+-  asmflags = common_flags
+-  cflags = common_flags
+-  ldflags = common_flags
+-
+   # Prevent Mac OS X AssertMacros.h (included by system header) from defining
+   # macros that collide with common names, like 'check', 'require', and
+   # 'verify'.
+diff -ur nix-build-v8-6.2.414.27.drv-0/build/config/sysroot.gni nix-build-v8-6.2.414.27.drv-1/v8-6.2.414.27-src/build/config/sysroot.gni
+--- nix-build-v8-6.2.414.27.drv-0/build/config/sysroot.gni	2017-10-13 22:30:24.000000000 +0200
++++ nix-build-v8-6.2.414.27.drv-1/build/config/sysroot.gni	2017-10-14 12:30:00.000000000 +0200
+@@ -71,8 +71,7 @@
+         "Missing sysroot ($sysroot). To fix, run: build/linux/sysroot_scripts/install-sysroot.py --arch=$_script_arch")
+   }
+ } else if (is_mac) {
+-  import("//build/config/mac/mac_sdk.gni")
+-  sysroot = mac_sdk_path
++  sysroot = ""
+ } else if (is_ios) {
+   import("//build/config/ios/ios_sdk.gni")
+   sysroot = ios_sdk_path
+diff -ur nix-build-v8-6.2.414.27.drv-0/build/toolchain/mac/BUILD.gn nix-build-v8-6.2.414.27.drv-1/v8-6.2.414.27-src/build/toolchain/mac/BUILD.gn
+--- nix-build-v8-6.2.414.27.drv-0/build/toolchain/mac/BUILD.gn	2017-10-13 22:30:19.000000000 +0200
++++ nix-build-v8-6.2.414.27.drv-1/build/toolchain/mac/BUILD.gn	2017-10-14 12:29:51.000000000 +0200
+@@ -11,7 +11,6 @@
+ if (is_ios) {
+   import("//build/config/ios/ios_sdk.gni")
+ }
+-import("//build/config/mac/mac_sdk.gni")
+ import("//build/config/mac/symbols.gni")
+ 
+ assert(host_os == "mac")
+@@ -84,13 +83,7 @@
+       host_toolchain = host_toolchain
+     }
+ 
+-    # Supports building with the version of clang shipped with Xcode when
+-    # targeting iOS by not respecting clang_base_path.
+-    if (toolchain_args.current_os == "ios" && use_xcode_clang) {
+-      prefix = ""
+-    } else {
+-      prefix = rebase_path("$clang_base_path/bin/", root_build_dir)
+-    }
++    prefix = ""
+ 
+     _cc = "${prefix}clang"
+     _cxx = "${prefix}clang++"
+@@ -425,27 +418,6 @@
+       description = "COPY_BUNDLE_DATA {{source}} {{output}}"
+       pool = ":bundle_pool($default_toolchain)"
+     }
+-    tool("compile_xcassets") {
+-      _tool = rebase_path("//build/toolchain/mac/compile_xcassets.py",
+-                          root_build_dir)
+-      if (is_ios) {
+-        _sdk_name = ios_sdk_name
+-        _min_deployment_target = ios_deployment_target
+-        _compress_pngs = ""
+-      } else {
+-        _sdk_name = mac_sdk_name
+-        _min_deployment_target = mac_deployment_target
+-        _compress_pngs = " -c "
+-      }
+-      command = "$env_wrapper rm -f {{output}} && " +
+-                "TOOL_VERSION=${tool_versions.compile_xcassets} " +
+-                "python $_tool -p $_sdk_name -t $_min_deployment_target " +
+-                "$_compress_pngs -T {{bundle_product_type}} -o {{output}} " +
+-                "{{inputs}}"
+-
+-      description = "COMPILE_XCASSETS {{output}}"
+-      pool = ":bundle_pool($default_toolchain)"
+-    }
+   }
+ }
+ 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1cd50d2e9578..31eb31b3c915 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10849,6 +10849,7 @@ with pkgs;
   };
 
   v8_6_x = callPackage ../development/libraries/v8/6_x.nix {
+    libtool = darwin.cctools;
     inherit (python2Packages) python;
   };
 
