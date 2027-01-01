From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastmcp: use addBinToPathHook
Date: Fri, 01 Jan 2027 22:57:00 +0000
Message-ID: <610344.patch.fc487831271b@nixpkgs.nixlore.dev>
In-Reply-To: <610344@nixpkgs.nixlore.dev>
References: <610344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610344/commits/fc487831271bd1b362a55090a0650a98743dfb40
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastmcp/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/fastmcp/default.nix b/pkgs/development/python-modules/fastmcp/default.nix
index d82c0a9e4b32..0f35574afbd7 100644
--- a/pkgs/development/python-modules/fastmcp/default.nix
+++ b/pkgs/development/python-modules/fastmcp/default.nix
@@ -15,6 +15,7 @@
   fastmcp-tasks,
 
   # tests
+  addBinToPathHook,
   dirty-equals,
   fastapi,
   inline-snapshot,
@@ -87,6 +88,7 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "fastmcp" ];
 
   nativeCheckInputs = [
+    addBinToPathHook
     dirty-equals
     fastapi
     inline-snapshot
@@ -112,11 +114,6 @@ buildPythonPackage (finalAttrs: {
   ++ finalAttrs.passthru.optional-dependencies.tasks
   ++ inline-snapshot.optional-dependencies.dirty-equals;
 
-  # Some tests spawn the `fastmcp` CLI
-  preCheck = ''
-    export PATH="$out/bin:$PATH"
-  '';
-
   disabledTests = [
     # Requires internet access
     "test_github_api_schema_performance"
