From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.bottombar: use finalAttrs
Date: Tue, 29 Dec 2026 17:16:12 +0000
Message-ID: <609025.patch.662721b7398e@nixpkgs.nixlore.dev>
In-Reply-To: <609025@nixpkgs.nixlore.dev>
References: <609025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609025/commits/662721b7398e3a797c2ae986fb5f7861287d80e8
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bottombar/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/bottombar/default.nix b/pkgs/development/python-modules/bottombar/default.nix
index 99aee0075bf7..3216126ba22b 100644
--- a/pkgs/development/python-modules/bottombar/default.nix
+++ b/pkgs/development/python-modules/bottombar/default.nix
@@ -5,7 +5,7 @@
   flit-core,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "bottombar";
   version = "2.1";
   pyproject = true;
@@ -13,7 +13,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "evalf";
     repo = "bottombar";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-W+Cbcgb664nVT/nsFdDruT688JWG2NZnF5hDDezTgnw=";
   };
 
@@ -29,8 +29,8 @@ buildPythonPackage rec {
   meta = {
     description = "Context manager that prints a status line at the bottom of a terminal window";
     homepage = "https://github.com/evalf/bottombar";
-    changelog = "https://github.com/evalf/bottombar/releases/tag/v${version}";
+    changelog = "https://github.com/evalf/bottombar/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ conni2461 ];
   };
-}
+})
