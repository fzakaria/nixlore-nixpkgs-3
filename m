From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nitrokey-app2: 2.5.2 -> 2.8.0
Date: Sat, 19 Dec 2026 01:11:27 +0000
Message-ID: <604466.patch.30bd9e3274df@nixpkgs.nixlore.dev>
In-Reply-To: <604466@nixpkgs.nixlore.dev>
References: <604466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604466/commits/30bd9e3274dfc89bf7b268917466ce540e7c65b0
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nitrokey-app2/package.nix | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ni/nitrokey-app2/package.nix b/pkgs/by-name/ni/nitrokey-app2/package.nix
index fc9b2c6b2f83..e5aee79d9a6c 100644
--- a/pkgs/by-name/ni/nitrokey-app2/package.nix
+++ b/pkgs/by-name/ni/nitrokey-app2/package.nix
@@ -15,16 +15,16 @@ let
     ;
 in
 
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "nitrokey-app2";
-  version = "2.5.2";
+  version = "2.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Nitrokey";
     repo = "nitrokey-app2";
-    tag = "v${version}";
-    hash = "sha256-HkGdu8A8xpZheO+2NcKkTPXZGln28CnhRQzdpwRUlRE=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7ImG9MTpytXzuOixvAPETNKxa1pRr5GE+LYRisUdOtc=";
   };
 
   nativeBuildInputs = [
@@ -44,12 +44,18 @@ python3Packages.buildPythonApplication rec {
   ];
 
   dependencies = with python3Packages; [
+    click
     fido2
     nitrokey
     pyside6
     usb-monitor
+    certifi
   ];
 
+  optional-dependencies = {
+    pcsc = python3Packages.nitrokey.optional-dependencies.ccid;
+  };
+
   pythonRelaxDeps = [ "nitrokey" ];
 
   pythonImportsCheck = [
@@ -70,12 +76,12 @@ python3Packages.buildPythonApplication rec {
   meta = {
     description = "This application allows to manage Nitrokey 3 devices";
     homepage = "https://github.com/Nitrokey/nitrokey-app2";
-    changelog = "https://github.com/Nitrokey/nitrokey-app2/releases/tag/${src.tag}";
+    changelog = "https://github.com/Nitrokey/nitrokey-app2/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       _999eagle
       panicgh
     ];
-    mainProgram = "nitrokeyapp";
+    mainProgram = "nitrokey-app2";
   };
-}
+})
