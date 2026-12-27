From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tsx: run test
Date: Sun, 27 Dec 2026 08:01:01 +0000
Message-ID: <607947.patch.46174f057b95@nixpkgs.nixlore.dev>
In-Reply-To: <607947@nixpkgs.nixlore.dev>
References: <607947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607947/commits/46174f057b957e8f878922a6e8a16a13370d85c1
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tsx/package.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ts/tsx/package.nix b/pkgs/by-name/ts/tsx/package.nix
index ba4e441b8c2b..cbd89a622b42 100644
--- a/pkgs/by-name/ts/tsx/package.nix
+++ b/pkgs/by-name/ts/tsx/package.nix
@@ -70,6 +70,10 @@ stdenv.mkDerivation (finalAttrs: {
 
     pnpm run build
 
+    runHook postBuild
+  '';
+
+  preInstall = ''
     # remove unneeded files
     find dist -type f \( -name '*.cts' -or -name '*.mts' -or -name '*.ts' \) -delete
 
@@ -80,8 +84,6 @@ stdenv.mkDerivation (finalAttrs: {
     # Clean up broken symlinks left behind by `pnpm prune`
     # https://github.com/pnpm/pnpm/issues/3645
     find node_modules -xtype l -delete
-
-    runHook postBuild
   '';
 
   installPhase = ''
@@ -95,8 +97,15 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  # 8 / 85 tests are failing, I do not know why, while regular usage shows no issues.
-  doCheck = false;
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+
+    pnpm run test
+
+    runHook postCheck
+  '';
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
