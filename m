From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] conan: 2.32.0 -> 2.36.0
Date: Sun, 27 Dec 2026 07:04:49 +0000
Message-ID: <607940.patch.0d1b03fefcf8@nixpkgs.nixlore.dev>
In-Reply-To: <607940@nixpkgs.nixlore.dev>
References: <607940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607940/commits/0d1b03fefcf82bbb18825f9e0838099c5188fd1c
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227070449.PlZdvrEROU_fEVmC52cl2Zka6fY67Q7GL_hRL7W9tI8@z>

---
 pkgs/by-name/co/conan/package.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/conan/package.nix b/pkgs/by-name/co/conan/package.nix
index 3a3d61e46325..0854a5dac548 100644
--- a/pkgs/by-name/co/conan/package.nix
+++ b/pkgs/by-name/co/conan/package.nix
@@ -6,20 +6,22 @@
   git,
   pkg-config,
   python3Packages,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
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
@@ -47,6 +49,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       pyyaml
       requests
       tqdm
+      truststore
       urllib3
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
@@ -76,6 +79,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "conan" ];
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "version";
+  # Without HOME, conan writes to /var/empty/.conan2 on Darwin.
+  versionCheckKeepEnvironment = [ "HOME" ];
+
   disabledTests = [
     # Tests require network access
     "TestFTP"
