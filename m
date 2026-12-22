From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ob-xf: 1.0.3 -> 1.1.1
Date: Tue, 22 Dec 2026 08:06:50 +0000
Message-ID: <605904.patch.f369b804fc8e@nixpkgs.nixlore.dev>
In-Reply-To: <605904@nixpkgs.nixlore.dev>
References: <605904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605904/commits/f369b804fc8ecc8213e3854eee5dd702852e6519
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222080650.d5-xH8-_sshEWZ3TwngrJxfgN6idKgO5CetSsODa79g@z>

---
 pkgs/by-name/ob/ob-xf/package.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ob/ob-xf/package.nix b/pkgs/by-name/ob/ob-xf/package.nix
index cd4ee53d22a3..58e3b96e4203 100644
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
@@ -19,25 +20,31 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ob-xf";
-  version = "1.0.3";
+  version = "1.1.1";
 
   src = fetchFromGitHub {
     owner = "surge-synthesizer";
     repo = "OB-Xf";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-MeknY3jiUTcnX29AtdYNci4dAF1uFCZRpwrxEH3YEEM=";
+    hash = "sha256-pxVIv5Rti+qo+glXQhVMSIg4sFOr675dqsjf7XaNoUY=";
   };
 
   postPatch = ''
-    # The build calls git at configure time to determine version info.
-    # Provide a static BUILD_VERSION file so git is not required.
+    # Upstream derives the fourth CMake version component from the date.
+    # Nix's reproducible timestamp can make it negative.
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'string(TIMESTAMP DAY_OF_YEAR "%j")' "" \
+      --replace-fail 'string(TIMESTAMP YEAR "%Y")' "" \
+      --replace-fail 'math(EXPR PART3 "(''${YEAR}-2025)*366 + ''${DAY_OF_YEAR}")' "" \
+      --replace-fail 'project(OB-Xf VERSION 1.1.1.''${PART3} LANGUAGES C CXX)' \
+                     'project(OB-Xf VERSION 1.1.1 LANGUAGES C CXX)'
+
     cat > BUILD_VERSION <<EOF
     SST_VERSION_INFO
-    5044e2e3
+    dbce2e0e
     v${finalAttrs.version}
     main
-    ${finalAttrs.version}
     EOF
   '';
 
@@ -54,6 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     alsa-lib
     freetype
     fontconfig
+    libGL
     libjack2
     libx11
     libxcursor
