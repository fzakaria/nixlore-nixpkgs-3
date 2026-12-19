From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nitrokey-app2: 2.5.2 -> 2.8.0
Date: Sat, 19 Dec 2026 01:11:27 +0000
Message-ID: <604466.patch.b48e62b0a014@nixpkgs.nixlore.dev>
In-Reply-To: <604466@nixpkgs.nixlore.dev>
References: <604466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604466/commits/b48e62b0a014512d774b47666303c43e7c4e85a8
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nitrokey-app2/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nitrokey-app2/package.nix b/pkgs/by-name/ni/nitrokey-app2/package.nix
index fc9b2c6b2f83..91a6c9b50421 100644
--- a/pkgs/by-name/ni/nitrokey-app2/package.nix
+++ b/pkgs/by-name/ni/nitrokey-app2/package.nix
@@ -17,14 +17,14 @@ in
 
 python3Packages.buildPythonApplication rec {
   pname = "nitrokey-app2";
-  version = "2.5.2";
+  version = "2.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Nitrokey";
     repo = "nitrokey-app2";
     tag = "v${version}";
-    hash = "sha256-HkGdu8A8xpZheO+2NcKkTPXZGln28CnhRQzdpwRUlRE=";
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
@@ -76,6 +82,6 @@ python3Packages.buildPythonApplication rec {
       _999eagle
       panicgh
     ];
-    mainProgram = "nitrokeyapp";
+    mainProgram = "nitrokey-app2";
   };
 }
