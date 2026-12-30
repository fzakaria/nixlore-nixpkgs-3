From: "Nia" <46850780+nyakase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sgdboop: add darwin support
Date: Wed, 30 Dec 2026 02:21:15 +0000
Message-ID: <609245.patch.8421ea8a5b4b@nixpkgs.nixlore.dev>
In-Reply-To: <609245@nixpkgs.nixlore.dev>
References: <609245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609245/commits/8421ea8a5b4b787d012c3e7d6684406b92f3c358
X-GitHub-Login: nyakase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sg/sgdboop/package.nix | 46 ++++++++++++++++++++++-------
 1 file changed, 35 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/sg/sgdboop/package.nix b/pkgs/by-name/sg/sgdboop/package.nix
index d4ff60b206a2..66ab823e6290 100644
--- a/pkgs/by-name/sg/sgdboop/package.nix
+++ b/pkgs/by-name/sg/sgdboop/package.nix
@@ -18,20 +18,43 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-OO4DXZlmCMaVl+z24Xy7BHVKc36QkWxVzilkNnAXkUA=";
   };
 
-  installPhase = ''
-    runHook preInstall
+  # https://github.com/llvm/llvm-project/issues/257354
+  env.LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-mllvm -aarch64-code-layout-opt-enable=fcmp-fcsel";
+  # can't and don't have to build for x86_64-darwin
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace Makefile --replace-fail "-arch arm64 -arch x86_64" "-arch arm64"
+  '';
 
-    install -Dm755 SGDBoop \
-      $out/bin/SGDBoop
+  installPhase =
+    if stdenv.hostPlatform.isLinux then
+      ''
+        runHook preInstall
 
-    install -Dm644 res/linux/com.steamgriddb.SGDBoop.desktop \
-      $out/share/applications/com.steamgriddb.SGDBoop.desktop
+        install -Dm755 SGDBoop \
+          $out/bin/SGDBoop
 
-    install -Dm444 res/com.steamgriddb.SGDBoop.svg \
-      $out/share/icons/hicolor/scalable/apps/com.steamgriddb.SGDBoop.svg
+        install -Dm644 res/linux/com.steamgriddb.SGDBoop.desktop \
+          $out/share/applications/com.steamgriddb.SGDBoop.desktop
 
-    runHook postInstall
-  '';
+        install -Dm444 res/com.steamgriddb.SGDBoop.svg \
+          $out/share/icons/hicolor/scalable/apps/com.steamgriddb.SGDBoop.svg
+
+        runHook postInstall
+      ''
+    else
+      ''
+        runHook preInstall
+
+        mkdir -p $out/Applications $out/bin
+
+        cp -R SGDBoop.app \
+          $out/Applications
+
+        ln -s $out/Applications/SGDBoop.app/Contents/MacOS/SGDBoop \
+          $out/bin/SGDBoop
+
+        runHook postInstall
+      '';
 
   nativeBuildInputs = [
     pkg-config
@@ -53,6 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
       fazzi
     ];
     mainProgram = "SGDBoop";
-    platforms = lib.platforms.linux;
+    mainDarwinApp = "SGDBoop.app";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
