From: "Viacheslav Lotsmanov" <lotsmanov89@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_psi-plus:_1.5.2140_=E2=86=92_2.1.47?=
Date: Mon, 28 Dec 2026 08:12:40 +0000
Message-ID: <608384.patch.c576a21d28a3@nixpkgs.nixlore.dev>
In-Reply-To: <608384@nixpkgs.nixlore.dev>
References: <608384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608384/commits/c576a21d28a3635258f8e3cfd33b0eb996fd12c0
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/psi-plus/package.nix | 98 ++++++++++++++--------------
 1 file changed, 49 insertions(+), 49 deletions(-)

diff --git a/pkgs/by-name/ps/psi-plus/package.nix b/pkgs/by-name/ps/psi-plus/package.nix
index 2017bd7e1bd6..3bcbbe23e505 100644
--- a/pkgs/by-name/ps/psi-plus/package.nix
+++ b/pkgs/by-name/ps/psi-plus/package.nix
@@ -3,107 +3,107 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  pkg-config,
   qt6,
   kdePackages,
   libxscrnsaver,
   hunspell,
-  libgcrypt,
-  libgpg-error,
   usrsctp,
-
-  chatType ? "basic", # See the assertion below for available options
-
-  enablePlugins ? true,
-  html-tidy,
+  openssl,
   http-parser,
-  libotr,
   libomemo-c,
+  protobufc,
 
-  # Voice messages
+  # Compatibility with Psi+ 1.x overrides
+  chatType ? null,
   voiceMessagesSupport ? true,
-  gst_all_1,
-  enablePsiMedia ? false,
-  pkg-config,
 
-  # For tests
-  psi-plus,
+  enablePlugins ? true,
+
+  # Audio/video calls
+  enablePsiMedia ? false,
+  gst_all_1,
+  srtp,
 }:
 
-assert lib.assertMsg (lib.toLower chatType != "webkit")
-  "psi-plus: chatType = \"webkit\" was removed because qtwebkit had known vulns and has no Qt6 equivalent. Use chatType = \"webengine\" instead.";
+assert lib.assertMsg (isNull chatType)
+  "psi-plus: chatType option is no longer supported since Psi v2";
 
-assert builtins.elem (lib.toLower chatType) [
-  "basic" # Basic implementation, no web stuff involved
-  "webengine"
-];
+assert lib.assertMsg voiceMessagesSupport (
+  "psi-plus: voiceMessagesSupport = false is no longer supported since Psi v2. "
+  + "Voice message support is always built in."
+);
 
 assert enablePsiMedia -> enablePlugins;
 
 stdenv.mkDerivation rec {
   pname = "psi-plus";
+  version = "2.1.47";
 
-  version = "1.5.2140";
   src = fetchFromGitHub {
     owner = "psi-plus";
     repo = "psi-plus-snapshots";
     tag = version;
-    hash = "sha256-cXgjskHb7Rx4FB+DW/cTlsNtdyWgXN3sBh9WBBCgliA=";
+    hash = "sha256-1eljnm+1Xuh1ElWv4Voy5YOk/AjYAnFomiFyjW+Jehs=";
   };
 
+  # Prevent Qt from cluttering the build log with UTF-8 locale warnings.
+  env.LC_ALL = "C.UTF-8";
+
   cmakeFlags = [
-    "-DCHAT_TYPE=${chatType}"
-    "-DENABLE_PLUGINS=${if enablePlugins then "ON" else "OFF"}"
-    "-DBUILD_PSIMEDIA=${if enablePsiMedia then "ON" else "OFF"}"
-    "-DUSE_QT6=ON"
+    # Bundled QCA prepends its own installation prefix to these paths.
+    "-DCMAKE_INSTALL_INCLUDEDIR=include"
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+
+    (lib.cmakeBool "ENABLE_PLUGINS" enablePlugins)
+    (lib.cmakeBool "BUILD_PSIMEDIA" enablePsiMedia)
+    (lib.cmakeBool "USE_QT6" true)
+    # Psi+ requires QCA 3 from the psi-im fork:
+    # https://github.com/psi-im/qca
+    (lib.cmakeBool "IRIS_BUNDLED_QCA" true)
+    (lib.cmakeBool "IRIS_BUNDLED_OMEMO_C" false)
+  ]
+  ++ lib.optionals enablePsiMedia [
+    (lib.cmakeBool "PSIMEDIA_ENABLE_SRTP" true)
   ];
 
   nativeBuildInputs = [
     cmake
+    pkg-config
     qt6.qttools
     qt6.wrapQtAppsHook
-  ]
-  ++ lib.optionals enablePsiMedia [
-    pkg-config
   ];
 
   buildInputs = [
     qt6.qtbase
+    qt6.qtimageformats
     qt6.qtmultimedia
-    kdePackages.qca
+    kdePackages.qtkeychain
     libxscrnsaver
     hunspell
-    libgcrypt
-    libgpg-error
     usrsctp
-    kdePackages.qtkeychain
-  ]
-  ++ lib.optionals voiceMessagesSupport [
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-  ]
-  ++ lib.optionals enablePlugins [
-    html-tidy
+    openssl # Required by bundled QCA3
     http-parser
-    libotr
     libomemo-c
+    protobufc # Required by libomemo-c
   ]
-  ++ lib.optionals (chatType == "webengine") [
-    qt6.qtwebengine
+  ++ lib.optionals enablePsiMedia [
+    srtp
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
   ];
 
-  preFixup = lib.optionalString voiceMessagesSupport ''
+  preFixup = lib.optionalString enablePsiMedia ''
     qtWrapperArgs+=(
       --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0"
     )
   '';
 
-  passthru.tests = {
-    webengine = psi-plus.override { chatType = "webengine"; };
-  };
-
   meta = {
     homepage = "https://github.com/psi-plus/psi-plus-snapshots";
-    description = "XMPP (Jabber) client based on Qt5";
+    description = "XMPP (Jabber) client based on Qt6";
     mainProgram = "psi-plus";
     maintainers = with lib.maintainers; [
       unclechu
