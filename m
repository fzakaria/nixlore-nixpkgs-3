From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.fastbencode: use finalAttrs
Date: Tue, 22 Dec 2026 20:07:19 +0000
Message-ID: <606102.patch.d82f23ba4495@nixpkgs.nixlore.dev>
In-Reply-To: <606102@nixpkgs.nixlore.dev>
References: <606102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606102/commits/d82f23ba449517928060417acbd24e3e889896d3
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/fastbencode/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/fastbencode/default.nix b/pkgs/development/python-modules/fastbencode/default.nix
index 7abd1d590fb2..bf9ae6e56766 100644
--- a/pkgs/development/python-modules/fastbencode/default.nix
+++ b/pkgs/development/python-modules/fastbencode/default.nix
@@ -10,7 +10,7 @@
   unittestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "fastbencode";
   version = "0.3.12";
   pyproject = true;
@@ -18,12 +18,12 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "breezy-team";
     repo = "fastbencode";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-LJtGFpmpP3OmRKZp4HUIlLXzpQpP7/bhvVXPR1Ihz6I=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit pname version src;
+    inherit (finalAttrs) pname version src;
     hash = "sha256-q936+CAqDxrzAo39lDBi4bEJCqtn+hmcrWQiep537os=";
   };
 
@@ -50,8 +50,8 @@ buildPythonPackage rec {
   meta = {
     description = "Fast implementation of bencode";
     homepage = "https://github.com/breezy-team/fastbencode";
-    changelog = "https://github.com/breezy-team/fastbencode/releases/tag/v${version}";
+    changelog = "https://github.com/breezy-team/fastbencode/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
-}
+})
