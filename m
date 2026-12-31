From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] python3Packages.appthreat-vulnerability-db: 6.7.8 -> 7.0.12
Date: Thu, 31 Dec 2026 09:48:46 +0000
Message-ID: <609763.patch.115ea0b1a2da@nixpkgs.nixlore.dev>
In-Reply-To: <609763@nixpkgs.nixlore.dev>
References: <609763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609763/commits/115ea0b1a2da121e740457652a60523ab636623a
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../appthreat-vulnerability-db/default.nix           | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix b/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
index f10145a767f4..f94da1ca443c 100644
--- a/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
+++ b/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
@@ -7,7 +7,6 @@
   fetchFromGitHub,
   httpx,
   msgpack,
-  oras,
   orjson,
   packaging,
   packageurl-python,
@@ -15,6 +14,7 @@
   pytest-cov-stub,
   pytestCheckHook,
   pyyaml,
+  requests,
   rich,
   semver,
   setuptools,
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "appthreat-vulnerability-db";
-  version = "6.7.8";
+  version = "7.0.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AppThreat";
     repo = "vulnerability-db";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-w5TOQOU/b6qRkFlyo7AANYrj2Vnt7/Bwlkkm0xeeSuU=";
+    hash = "sha256-qL3jRGWK+nOomp/k7MoP4FyRox5EDbvB60vV/ep9WcY=";
   };
 
   pythonRelaxDeps = [
@@ -51,20 +51,18 @@ buildPythonPackage (finalAttrs: {
     packaging
     packageurl-python
     pydantic
+    requests
     rich
     semver
     tabulate
   ]
-  ++ httpx.optional-dependencies.http2
-  ++ pydantic.optional-dependencies.email;
+  ++ httpx.optional-dependencies.http2;
 
   optional-dependencies = {
     all = [
-      oras
       pyyaml
     ];
     custom = [ pyyaml ];
-    oras = [ oras ];
   };
 
   nativeCheckInputs = [
