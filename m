From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mdformat-admon: fix build
Date: Thu, 31 Dec 2026 00:58:20 +0000
Message-ID: <609657.patch.c2b76c3e5ed5@nixpkgs.nixlore.dev>
In-Reply-To: <609657@nixpkgs.nixlore.dev>
References: <609657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609657/commits/c2b76c3e5ed5793b26ded43a7d1096db67e3a364
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mdformat-admon/default.nix          | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/mdformat-admon/default.nix b/pkgs/development/python-modules/mdformat-admon/default.nix
index 16585db0f30d..7103ff144c8e 100644
--- a/pkgs/development/python-modules/mdformat-admon/default.nix
+++ b/pkgs/development/python-modules/mdformat-admon/default.nix
@@ -8,7 +8,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "mdformat-admon";
   version = "2.1.1";
   pyproject = true;
@@ -16,13 +16,15 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "KyleKing";
     repo = "mdformat-admon";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-y0TNyje2OXBY4oo9kBePlqSZAU36vbQQKZUPm/u6DAc=";
   };
 
+  pythonRelaxBuildSystem = [ "flit-core" ];
+
   nativeBuildInputs = [ flit-core ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     mdformat
     mdit-py-plugins
   ];
@@ -35,4 +37,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ aldoborrero ];
   };
-}
+})
