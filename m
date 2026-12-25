From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pytube: use finalAttrs
Date: Fri, 25 Dec 2026 21:30:45 +0000
Message-ID: <607404.patch.0787e5b017a2@nixpkgs.nixlore.dev>
In-Reply-To: <607404@nixpkgs.nixlore.dev>
References: <607404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607404/commits/0787e5b017a2b698521332b55394092260ae1cf4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytube/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pytube/default.nix b/pkgs/development/python-modules/pytube/default.nix
index 87baece5874b..b756e172fd6b 100644
--- a/pkgs/development/python-modules/pytube/default.nix
+++ b/pkgs/development/python-modules/pytube/default.nix
@@ -6,7 +6,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pytube";
   version = "17.0.0";
   pyproject = true;
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "pytube";
     repo = "pytube";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-HX5Oxdg5A4QVGuaPC1NuFHX76qeq+68AkTVNIKuWPS0=";
   };
 
@@ -27,11 +27,11 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "pytube" ];
 
   meta = {
-    changelog = "https://github.com/pytube/pytube/releases/tag/${src.tag}";
+    changelog = "https://github.com/pytube/pytube/releases/tag/${finalAttrs.src.tag}";
     description = "Python 3 library for downloading YouTube Videos";
     mainProgram = "pytube";
     homepage = "https://github.com/nficano/pytube";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
