From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] kelivo: make extraWrapProgramArgs a list, clean up
Date: Thu, 26 Nov 2026 14:41:33 +0000
Message-ID: <593662.patch.70968db6634d@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/70968db6634dd7dfda6344a60ef84ec4a1026153
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144133.v-KBhvPzX_fuePGnAcHdZ5H5bBB4QqYV6XeYrBUFk5Q@z>

---
 pkgs/by-name/ke/kelivo/package.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ke/kelivo/package.nix b/pkgs/by-name/ke/kelivo/package.nix
index d8c542f5c664..2b42729aa06a 100644
--- a/pkgs/by-name/ke/kelivo/package.nix
+++ b/pkgs/by-name/ke/kelivo/package.nix
@@ -15,9 +15,6 @@ flutter344.buildFlutterApplication (finalAttrs: {
   pname = "kelivo";
   version = "1.3.4";
 
-  strictDeps = true;
-  __structuredAttrs = true;
-
   src = fetchFromGitHub {
     owner = "Chevey339";
     repo = "kelivo";
@@ -27,9 +24,6 @@ flutter344.buildFlutterApplication (finalAttrs: {
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
-  # Under `__structuredAttrs = true`, passAsFile leaves pubspecLockFilePath empty.
-  env.pubspecLockFilePath = "./pubspec.lock.json";
-
   nativeBuildInputs = [ copyDesktopItems ];
 
   buildInputs = [
@@ -41,9 +35,12 @@ flutter344.buildFlutterApplication (finalAttrs: {
     libayatana-appindicator
   ];
 
-  extraWrapProgramArgs = ''
-    --prefix LD_LIBRARY_PATH : $out/app/kelivo/lib
-  '';
+  extraWrapProgramArgs = [
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    "$out/app/kelivo/lib"
+  ];
 
   postInstall = ''
     install -Dm644 assets/app_icon.png $out/share/icons/hicolor/1024x1024/apps/kelivo.png
