From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.datalad: cosmetic cleanup
Date: Wed, 30 Dec 2026 00:56:30 +0000
Message-ID: <609227.patch.e94a3df1a3a1@nixpkgs.nixlore.dev>
In-Reply-To: <609227@nixpkgs.nixlore.dev>
References: <609227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609227/commits/e94a3df1a3a196f7049b71ff7042ce188de3fe50
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230005630.Q5nBPwGt5snSUAsgzivhrf1zkgRB-Tf1nTmM2_6lIp8@z>

---
 .../python-modules/datalad/default.nix        | 52 +++++++++++--------
 1 file changed, 31 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/datalad/default.nix b/pkgs/development/python-modules/datalad/default.nix
index 781be52dcbe5..d58342d3f64c 100644
--- a/pkgs/development/python-modules/datalad/default.nix
+++ b/pkgs/development/python-modules/datalad/default.nix
@@ -1,16 +1,25 @@
 {
-  buildPythonPackage,
   lib,
-  setuptools,
   stdenv,
+  buildPythonPackage,
   fetchFromGitHub,
-  installShellFiles,
-  versionCheckHook,
+
+  # nativeBuildInputs
   gitMinimal,
+  installShellFiles,
+
+  # build-system
+  setuptools,
   versioneer,
-  # core
+
+  # dependencies
+  argcomplete,
+
+  # optional-dependencies
+  # core:
   platformdirs,
   chardet,
+  distro,
   iso8601,
   humanize,
   fasteners,
@@ -19,34 +28,35 @@
   tqdm,
   annexremote,
   looseversion,
-  git-annex,
   giturlparse,
-  # downloaders
+  colorama,
+  # downloaders:
   boto3,
   keyrings-alt,
   keyring,
   msgpack,
   requests,
-  # publish
+  # publish:
   python-gitlab,
-  # misc
-  argcomplete,
+  # misc:
   pyperclip,
   python-dateutil,
-  # duecredit
+  # duecredit:
   duecredit,
-  distro,
-  # win
-  colorama,
+
+  # postInstall
+  git-annex,
+
   # tests
   addBinToPathHook,
   bashInteractive,
+  curl,
+  httpretty,
+  p7zip,
   pytest-retry,
   pytest-xdist,
   pytestCheckHook,
-  p7zip,
-  curl,
-  httpretty,
+  versionCheckHook,
   writableTmpDirAsHomeHook,
 }:
 
@@ -181,15 +191,15 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     addBinToPathHook
     bashInteractive
+    curl
+    git-annex
+    httpretty
     p7zip
     pytest-retry
     pytest-xdist
     pytestCheckHook
-    git-annex
-    curl
-    httpretty
-    writableTmpDirAsHomeHook
     versionCheckHook
+    writableTmpDirAsHomeHook
   ];
 
   pytestFlags = [
