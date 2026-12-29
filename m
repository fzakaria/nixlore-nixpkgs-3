From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.datalad: 1.8.1 -> 1.9.0
Date: Tue, 29 Dec 2026 19:50:32 +0000
Message-ID: <609080.patch.d2b020f42040@nixpkgs.nixlore.dev>
In-Reply-To: <609080@nixpkgs.nixlore.dev>
References: <609080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609080/commits/d2b020f4204092e0ea05abe905024f081147542c
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/datalad/default.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/datalad/default.nix b/pkgs/development/python-modules/datalad/default.nix
index 168744897115..e7ab0991588c 100644
--- a/pkgs/development/python-modules/datalad/default.nix
+++ b/pkgs/development/python-modules/datalad/default.nix
@@ -48,21 +48,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "datalad";
-  version = "1.8.1";
+  version = "1.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "datalad";
     repo = "datalad";
     tag = finalAttrs.version;
-    hash = "sha256-+iw9zRL8eyOGwlyHed8hyDkSJ91/DQZ2zwQ8Yj80sWM=";
+    hash = "sha256-viZ+DSQpZ88cXTksciL8u7QodP2u28ih0E6J1AwAvo0=";
   };
 
-  postPatch = ''
-    # Remove vendorized versioneer.py
-    rm versioneer.py
-  '';
-
   nativeBuildInputs = [
     installShellFiles
     git
@@ -169,11 +164,6 @@ buildPythonPackage (finalAttrs: {
     httpretty
   ];
 
-  pytestFlags = [
-    # Deprecated in 3.13. Use exc_type_str instead.
-    "-Wignore::DeprecationWarning"
-  ];
-
   # Tests use ports on localhost
   __darwinAllowLocalNetworking = true;
 
