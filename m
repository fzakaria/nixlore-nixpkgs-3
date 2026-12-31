From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] python3Packages.ds-server-lib: disable failing tests
Date: Thu, 31 Dec 2026 09:48:49 +0000
Message-ID: <609763.patch.cf6e1f8b46a5@nixpkgs.nixlore.dev>
In-Reply-To: <609763@nixpkgs.nixlore.dev>
References: <609763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609763/commits/cf6e1f8b46a58efca7fe8a12f1eaf9728ea107ae
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../development/python-modules/ds-server-lib/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ds-server-lib/default.nix b/pkgs/development/python-modules/ds-server-lib/default.nix
index c490d0258eca..7845e11feec0 100644
--- a/pkgs/development/python-modules/ds-server-lib/default.nix
+++ b/pkgs/development/python-modules/ds-server-lib/default.nix
@@ -20,12 +20,12 @@
   writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "ds-server-lib";
   inherit (dep-scan) version src;
   pyproject = true;
 
-  sourceRoot = "${src.name}/packages/server-lib";
+  sourceRoot = "${finalAttrs.src.name}/packages/server-lib";
 
   build-system = [
     setuptools
@@ -51,6 +51,9 @@ buildPythonPackage rec {
   disabledTests = [
     # AssertionError
     "test_validate_remote_url_accepts_plain_public_url"
+    # Requires dep-scan (circular dependency)
+    "test_go_scan_request_reaches_golem_without_a_cgo_opt_in"
+    "test_go_scan_request_runs_golem_with_cgo_disabled"
   ];
 
   meta = {
@@ -62,4 +65,4 @@ buildPythonPackage rec {
       teams
       ;
   };
-}
+})
