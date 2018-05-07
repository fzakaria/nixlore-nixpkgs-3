From: =?utf-8?q?Josef_Kemetm=C3=BCller?= <josef.kemetmueller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] WIP - qt5.qtwebengine: fix darwin build
Date: Mon, 07 May 2018 22:51:01 +0000
Message-ID: <40149.patch.b53c46b9ff36@nixpkgs.nixlore.dev>
In-Reply-To: <40149@nixpkgs.nixlore.dev>
References: <40149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40149/commits/b53c46b9ff36401eaa61dba2288baa1a6d6ac70c
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/openbsm/default.nix |  2 +-
 .../libraries/qt-5/modules/qtwebengine.nix    | 21 +++++++++++++++----
 2 files changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/openbsm/default.nix b/pkgs/development/libraries/openbsm/default.nix
index 9f75bff40e9a..107983a11450 100644
--- a/pkgs/development/libraries/openbsm/default.nix
+++ b/pkgs/development/libraries/openbsm/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
     sha256 = "0b98359hd8mm585sh145ss828pg2y8vgz38lqrb7nypapiyqdnd1";
   };
 
-  patches = [ ./bsm-add-audit_token_to_pid.patch ];
+  # patches = [ ./bsm-add-audit_token_to_pid.patch ];
 
   meta = {
     homepage = http://www.openbsm.org/;
diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
index 601f5c12ee7b..9bd3bbc21f7e 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
@@ -68,10 +68,26 @@ qtModule {
       substituteInPlace mkspecs/features/platform.prf \
         --replace "lessThan(QMAKE_XCODE_VERSION, 7.3)" false \
         --replace "/usr/bin/xcodebuild" "xcodebuild"
-
+      substituteInPlace src/3rdparty/chromium/sandbox/mac/seatbelt.cc \
+        --replace "<sandbox.h>" '"${darwin.apple_sdk.sdk}/include/sandbox.h"'
       substituteInPlace src/3rdparty/chromium/build/mac_toolchain.py \
         --replace "/usr/bin/xcode-select" "xcode-select"
 
+      substituteInPlace src/3rdparty/chromium/sandbox/mac/xpc_message_server.cc \
+        --replace "audit_token_to_pid(token)" "(token.val[5])"
+      substituteInPlace src/3rdparty/chromium/base/mac/mach_port_broker.mm \
+        --replace "audit_token_to_pid(msg.trailer.msgh_audit)" "(msg.trailer.msgh_audit.val[5])"
+      substituteInPlace src/3rdparty/chromium/sandbox/mac/bootstrap_sandbox.cc \
+        --replace "audit_token_to_pid(msg.trailer.msgh_audit)" "(msg.trailer.msgh_audit.val[5])"
+      substituteInPlace src/3rdparty/chromium/sandbox/mac/mach_message_server.cc \
+        --replace "audit_token_to_pid(trailer->msgh_audit)" "(trailer->msgh_audit.val[5])"
+      substituteInPlace src/3rdparty/chromium/sandbox/mac/mach_message_server.cc \
+        --replace "audit_token_to_pid(token)" "(token.val[5])"
+      substituteInPlace src/3rdparty/chromium/third_party/crashpad/crashpad/util/mach/mach_message.cc \
+        --replace "audit_token_to_pid(audit_trailer->msgh_audit)" "(audit_trailer->msgh_audit.val[5])"
+
+
+
       substituteInPlace src/core/config/mac_osx.pri \
         --replace /usr ${stdenv.cc} \
         --replace "isEmpty(QMAKE_MAC_SDK_VERSION)" false
@@ -107,9 +123,6 @@ EOF
   NIX_CFLAGS_COMPILE = lib.optionals stdenv.isDarwin [
     "-DMAC_OS_X_VERSION_MAX_ALLOWED=MAC_OS_X_VERSION_10_10"
     "-DMAC_OS_X_VERSION_MIN_REQUIRED=MAC_OS_X_VERSION_10_10"
-
-    # Apple has some secret stuff they don't share with OpenBSM
-    "-Daudit_token_to_pid(a)=(a.val[5])"
   ];
 
   preConfigure = ''
