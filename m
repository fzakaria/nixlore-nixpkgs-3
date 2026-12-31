From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.ds-server-lib: disable failing tests
Date: Thu, 31 Dec 2026 03:28:49 +0000
Message-ID: <609696.patch.1c0db799dae8@nixpkgs.nixlore.dev>
In-Reply-To: <609696@nixpkgs.nixlore.dev>
References: <609696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609696/commits/1c0db799dae8ec8c57ad9eec93992ea81b1bbb6b
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/development/python-modules/ds-server-lib/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ds-server-lib/default.nix b/pkgs/development/python-modules/ds-server-lib/default.nix
index c490d0258eca..0eb5a15af52f 100644
--- a/pkgs/development/python-modules/ds-server-lib/default.nix
+++ b/pkgs/development/python-modules/ds-server-lib/default.nix
@@ -20,7 +20,7 @@
   writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "ds-server-lib";
   inherit (dep-scan) version src;
   pyproject = true;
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
