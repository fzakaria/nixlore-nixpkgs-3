From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] conan: 2.32.0 -> 2.36.0
Date: Sun, 27 Dec 2026 07:04:49 +0000
Message-ID: <607940.patch.daf2705d9b35@nixpkgs.nixlore.dev>
In-Reply-To: <607940@nixpkgs.nixlore.dev>
References: <607940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607940/commits/daf2705d9b35953c575557a2e0a9a27c1cea67d6
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/conan/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/conan/package.nix b/pkgs/by-name/co/conan/package.nix
index 3a3d61e46325..bb4ab462e2c7 100644
--- a/pkgs/by-name/co/conan/package.nix
+++ b/pkgs/by-name/co/conan/package.nix
@@ -6,20 +6,21 @@
   git,
   pkg-config,
   python3Packages,
+  versionCheckHook,
   xcbuild,
   zlib,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "conan";
-  version = "2.32.0";
+  version = "2.36.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "conan-io";
     repo = "conan";
     tag = finalAttrs.version;
-    hash = "sha256-UTwJ5UdniDWt0oX6Wy2NeNnAZ08XUd4qMSTm4/ZMXPM=";
+    hash = "sha256-mPtsq4kemEbno7+rk426Jm5uhS1HICB9Q6uGWbc8swg=";
   };
 
   pythonRelaxDeps = [
@@ -47,6 +48,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       pyyaml
       requests
       tqdm
+      truststore
       urllib3
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
@@ -76,6 +78,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "conan" ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "version";
+
   disabledTests = [
     # Tests require network access
     "TestFTP"
