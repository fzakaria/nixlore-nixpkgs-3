From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ob-xf: 1.0.3 -> 1.1.0
Date: Tue, 22 Dec 2026 08:06:50 +0000
Message-ID: <605904.patch.3526111a74ec@nixpkgs.nixlore.dev>
In-Reply-To: <605904@nixpkgs.nixlore.dev>
References: <605904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605904/commits/3526111a74ec36a7184f7a8ef20bec5be90da181
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/ob-xf/package.nix | 30 +++++++++++++++++++-----------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ob/ob-xf/package.nix b/pkgs/by-name/ob/ob-xf/package.nix
index cd4ee53d22a3..a46d986e37da 100644
--- a/pkgs/by-name/ob/ob-xf/package.nix
+++ b/pkgs/by-name/ob/ob-xf/package.nix
@@ -8,6 +8,7 @@
   alsa-lib,
   freetype,
   fontconfig,
+  libGL,
   libjack2,
   libx11,
   libxcursor,
@@ -19,26 +20,32 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ob-xf";
-  version = "1.0.3";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "surge-synthesizer";
     repo = "OB-Xf";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-MeknY3jiUTcnX29AtdYNci4dAF1uFCZRpwrxEH3YEEM=";
+    hash = "sha256-R2ZCmVSn2UrVltF/8/uoO8foSyrrwTGOxvIdXVOtH+M=";
   };
 
   postPatch = ''
-    # The build calls git at configure time to determine version info.
-    # Provide a static BUILD_VERSION file so git is not required.
-    cat > BUILD_VERSION <<EOF
-    SST_VERSION_INFO
-    5044e2e3
-    v${finalAttrs.version}
-    main
-    ${finalAttrs.version}
-    EOF
+    # Upstream derives the fourth CMake version component from the date.
+    # Nix's reproducible timestamp can make it negative.
+    substituteInPlace CMakeLists.txt \
+        --replace-fail 'string(TIMESTAMP DAY_OF_YEAR "%j")' '# fixed build version' \
+        --replace-fail 'string(TIMESTAMP YEAR "%Y")' "" \
+        --replace-fail 'math(EXPR PART3 "(''${YEAR}-2025)*366 + ''${DAY_OF_YEAR}")' "" \
+        --replace-fail 'project(OB-Xf VERSION 1.1.0.''${PART3} LANGUAGES C CXX)' \
+                    'project(OB-Xf VERSION 1.1.0.1 LANGUAGES C CXX)'
+
+      cat > BUILD_VERSION <<EOF
+      SST_VERSION_INFO
+      dbce2e0e
+      v${finalAttrs.version}
+      main
+      EOF
   '';
 
   __structuredAttrs = true;
@@ -54,6 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     alsa-lib
     freetype
     fontconfig
+    libGL
     libjack2
     libx11
     libxcursor
