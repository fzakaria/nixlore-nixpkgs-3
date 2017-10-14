From: "Stefan Siegl" <stesie@brokenpipe.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gn: support darwin platform
Date: Sat, 14 Oct 2017 19:53:54 +0000
Message-ID: <30419.patch.35f135acce83@nixpkgs.nixlore.dev>
In-Reply-To: <30419@nixpkgs.nixlore.dev>
References: <30419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30419/commits/35f135acce8335313d111b2b374f5f0c62f2133f
X-GitHub-Login: stesie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gn/NSPressureConfiguration.patch          | 33 ++++++++
 .../gn/RemoveGetModelIdentifier.patch         | 76 +++++++++++++++++++
 .../tools/build-managers/gn/bootstrap.patch   | 20 +++++
 .../tools/build-managers/gn/default.nix       | 36 +++++++--
 pkgs/top-level/all-packages.nix               |  5 +-
 5 files changed, 164 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/tools/build-managers/gn/NSPressureConfiguration.patch
 create mode 100644 pkgs/development/tools/build-managers/gn/RemoveGetModelIdentifier.patch
 create mode 100644 pkgs/development/tools/build-managers/gn/bootstrap.patch

diff --git a/pkgs/development/tools/build-managers/gn/NSPressureConfiguration.patch b/pkgs/development/tools/build-managers/gn/NSPressureConfiguration.patch
new file mode 100644
index 000000000000..73899017b8ce
--- /dev/null
+++ b/pkgs/development/tools/build-managers/gn/NSPressureConfiguration.patch
@@ -0,0 +1,33 @@
+--- a/base/mac/sdk_forward_declarations.h.orig	2017-10-13 22:49:16.000000000 +0200
++++ a/base/mac/sdk_forward_declarations.h	2017-10-13 22:48:16.000000000 +0200
+@@ -41,10 +41,6 @@
+ };
+ typedef NSInteger NSPressureBehavior;
+ 
+-@interface NSPressureConfiguration : NSObject
+-- (instancetype)initWithPressureBehavior:(NSPressureBehavior)pressureBehavior;
+-@end
+-
+ enum {
+   NSSpringLoadingHighlightNone = 0,
+   NSSpringLoadingHighlightStandard,
+@@ -187,19 +187,6 @@
+ - (NSLayoutConstraint*)constraintGreaterThanOrEqualToConstant:(CGFloat)c;
+ @end
+ 
+-@interface NSView (ElCapitanSDK)
+-- (void)setPressureConfiguration:(NSPressureConfiguration*)aConfiguration
+-    API_AVAILABLE(macos(10.11));
+-@property(readonly, strong)
+-    NSLayoutXAxisAnchor* leftAnchor API_AVAILABLE(macos(10.11));
+-@property(readonly, strong)
+-    NSLayoutXAxisAnchor* rightAnchor API_AVAILABLE(macos(10.11));
+-@property(readonly, strong)
+-    NSLayoutYAxisAnchor* bottomAnchor API_AVAILABLE(macos(10.11));
+-@property(readonly, strong)
+-    NSLayoutDimension* widthAnchor API_AVAILABLE(macos(10.11));
+-@end
+-
+ @interface NSWindow (ElCapitanSDK)
+ - (void)performWindowDragWithEvent:(NSEvent*)event;
+ @end
diff --git a/pkgs/development/tools/build-managers/gn/RemoveGetModelIdentifier.patch b/pkgs/development/tools/build-managers/gn/RemoveGetModelIdentifier.patch
new file mode 100644
index 000000000000..1dbaec93465c
--- /dev/null
+++ b/pkgs/development/tools/build-managers/gn/RemoveGetModelIdentifier.patch
@@ -0,0 +1,76 @@
+diff --git a/base/mac/mac_util.h b/base/mac/mac_util.h
+index 67d188084..8c0a78e8f 100644
+--- a/base/mac/mac_util.h
++++ b/base/mac/mac_util.h
+@@ -158,18 +158,6 @@ inline bool IsOSLaterThan10_12_DontCallThis() {
+   return !IsAtMostOS10_12();
+ }
+ 
+-// Retrieve the system's model identifier string from the IOKit registry:
+-// for example, "MacPro4,1", "MacBookPro6,1". Returns empty string upon
+-// failure.
+-BASE_EXPORT std::string GetModelIdentifier();
+-
+-// Parse a model identifier string; for example, into ("MacBookPro", 6, 1).
+-// If any error occurs, none of the input pointers are touched.
+-BASE_EXPORT bool ParseModelIdentifier(const std::string& ident,
+-                                      std::string* type,
+-                                      int32_t* major,
+-                                      int32_t* minor);
+-
+ }  // namespace mac
+ }  // namespace base
+ 
+diff --git a/base/mac/mac_util.mm b/base/mac/mac_util.mm
+index 9615f9d2e..7f825e5b4 100644
+--- a/base/mac/mac_util.mm
++++ b/base/mac/mac_util.mm
+@@ -434,48 +434,5 @@ int MacOSXMinorVersion() {
+ }
+ }  // namespace internal
+ 
+-std::string GetModelIdentifier() {
+-  std::string return_string;
+-  ScopedIOObject<io_service_t> platform_expert(
+-      IOServiceGetMatchingService(kIOMasterPortDefault,
+-                                  IOServiceMatching("IOPlatformExpertDevice")));
+-  if (platform_expert) {
+-    ScopedCFTypeRef<CFDataRef> model_data(
+-        static_cast<CFDataRef>(IORegistryEntryCreateCFProperty(
+-            platform_expert,
+-            CFSTR("model"),
+-            kCFAllocatorDefault,
+-            0)));
+-    if (model_data) {
+-      return_string =
+-          reinterpret_cast<const char*>(CFDataGetBytePtr(model_data));
+-    }
+-  }
+-  return return_string;
+-}
+-
+-bool ParseModelIdentifier(const std::string& ident,
+-                          std::string* type,
+-                          int32_t* major,
+-                          int32_t* minor) {
+-  size_t number_loc = ident.find_first_of("0123456789");
+-  if (number_loc == std::string::npos)
+-    return false;
+-  size_t comma_loc = ident.find(',', number_loc);
+-  if (comma_loc == std::string::npos)
+-    return false;
+-  int32_t major_tmp, minor_tmp;
+-  std::string::const_iterator begin = ident.begin();
+-  if (!StringToInt(
+-          StringPiece(begin + number_loc, begin + comma_loc), &major_tmp) ||
+-      !StringToInt(
+-          StringPiece(begin + comma_loc + 1, ident.end()), &minor_tmp))
+-    return false;
+-  *type = ident.substr(0, number_loc);
+-  *major = major_tmp;
+-  *minor = minor_tmp;
+-  return true;
+-}
+-
+ }  // namespace mac
+ }  // namespace base
diff --git a/pkgs/development/tools/build-managers/gn/bootstrap.patch b/pkgs/development/tools/build-managers/gn/bootstrap.patch
new file mode 100644
index 000000000000..54766fb1ca79
--- /dev/null
+++ b/pkgs/development/tools/build-managers/gn/bootstrap.patch
@@ -0,0 +1,20 @@
+diff --git a/bootstrap/bootstrap.py b/bootstrap/bootstrap.py
+index f154ed2..690f614 100755
+--- a/tools/gn/bootstrap/bootstrap.py
++++ b/tools/gn/bootstrap/bootstrap.py
+@@ -691,11 +691,15 @@ def write_gn_ninja(path, root_gen_dir, options):
+         'base/mac/bundle_locations.mm',
+         'base/mac/call_with_eh_frame.cc',
+         'base/mac/call_with_eh_frame_asm.S',
++        'base/mac/dispatch_source_mach.cc',
+         'base/mac/foundation_util.mm',
++        'base/mac/mac_logging.mm',
+         'base/mac/mach_logging.cc',
++        'base/mac/mac_util.mm',
+         'base/mac/scoped_mach_port.cc',
+         'base/mac/scoped_mach_vm.cc',
+         'base/mac/scoped_nsautorelease_pool.mm',
++        'base/mac/scoped_nsobject.mm',
+         'base/memory/shared_memory_handle_mac.cc',
+         'base/memory/shared_memory_mac.cc',
+         'base/message_loop/message_pump_mac.mm',
diff --git a/pkgs/development/tools/build-managers/gn/default.nix b/pkgs/development/tools/build-managers/gn/default.nix
index 389fb6719d1c..265b952ad0dc 100644
--- a/pkgs/development/tools/build-managers/gn/default.nix
+++ b/pkgs/development/tools/build-managers/gn/default.nix
@@ -1,4 +1,5 @@
-{ stdenv, lib, fetchgit, fetchurl, libevent, ninja, python }:
+{ stdenv, lib, fetchgit, fetchurl, libevent, libtool, ninja, python
+, AppKit, ApplicationServices, Cocoa, CoreBluetooth, Foundation, ImageCaptureCore }:
 
 let
   depsGit = {
@@ -29,6 +30,11 @@ let
     };
   };
 
+  appleApsl = fetchurl {
+    url = "https://chromium.googlesource.com/chromium/src/third_party/+archive/7b93eb6514e15b92eb8d8b1767b92612c12c3364/apple_apsl.tar.gz";
+    sha256 = "00s9nfgz30877h48jd1831l1fp05i33cpya7264scm9firw3r0id";
+  };
+
 in
   stdenv.mkDerivation rec {
     name = "gn";
@@ -41,22 +47,42 @@ in
           mkdir -p $sourceRoot/${n}
           cp -r ${v}/* $sourceRoot/${n}
         '') depsGit)}
+    '' + stdenv.lib.strings.optionalString stdenv.isDarwin ''
+      mkdir -p third_party/apple_apsl
+      tar -C third_party/apple_apsl -xf ${appleApsl}
+    '';
+
+    prePatch = ''
+      chmod u+w -R .
     '';
 
+    patches = stdenv.lib.optionals stdenv.isDarwin [
+      # Remove NSPressureConfiguration stuff, which is only available on MacOS 10.11+ and not part
+      # of the platform libraries in nixpkgs
+      ./NSPressureConfiguration.patch
+
+      # also just remove GetModelIdentifier stuff from base library, which isn't used by GN itself
+      # yet cannot be linked because of old IOKit
+      ./RemoveGetModelIdentifier.patch
+
+      # fix bootstrap, compile in some files listed in BUILD.gn, yet missing from bootstrap script
+      ./bootstrap.patch
+    ];
+
     postPatch = ''
       # Patch shebands (for sandbox build)
-      chmod u+w -R build
       patchShebangs build
 
       # Patch out Chromium-bundled libevent
-      chmod u+w tools/gn/bootstrap tools/gn/bootstrap/bootstrap.py
       sed -i -e '/static_libraries.*libevent/,/^ *\]\?[})]$/d' \
           tools/gn/bootstrap/bootstrap.py
     '';
 
     NIX_LDFLAGS = "-levent";
 
-    nativeBuildInputs = [ ninja python ];
+    nativeBuildInputs = [ ninja python ] ++ stdenv.lib.optional stdenv.isDarwin [
+      libtool AppKit ApplicationServices Cocoa CoreBluetooth Foundation ImageCaptureCore
+    ];
     buildInputs = [ libevent ];
 
     buildPhase = ''
@@ -71,7 +97,7 @@ in
       description = "A meta-build system that generates NinjaBuild files";
       homepage = https://chromium.googlesource.com/chromium/src/tools/gn;
       license = licenses.bsd3;
-      platforms = platforms.linux;
+      platforms = platforms.linux ++ platforms.darwin;
       maintainers = [ maintainers.stesie ];
     };
   }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6b595c943114..1cd50d2e9578 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7395,7 +7395,10 @@ with pkgs;
 
   ninja = callPackage ../development/tools/build-managers/ninja { };
 
-  gn = callPackage ../development/tools/build-managers/gn { };
+  gn = callPackage ../development/tools/build-managers/gn {
+    inherit (darwin.apple_sdk.frameworks) AppKit ApplicationServices Cocoa CoreBluetooth Foundation ImageCaptureCore;
+    libtool = darwin.cctools;
+  };
 
   nixbang = callPackage ../development/tools/misc/nixbang {
       pythonPackages = python3Packages;
