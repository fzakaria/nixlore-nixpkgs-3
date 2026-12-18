From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.jaraco-path: avoid rebuilds on non-darwin platforms
Date: Fri, 18 Dec 2026 02:28:23 +0000
Message-ID: <604032.patch.e6ea9971c691@nixpkgs.nixlore.dev>
In-Reply-To: <604032@nixpkgs.nixlore.dev>
References: <604032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604032/commits/e6ea9971c6910fe123cdbf1da074e5e88021911d
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jaraco-path/default.nix    | 30 +++++++++----------
 1 file changed, 14 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/jaraco-path/default.nix b/pkgs/development/python-modules/jaraco-path/default.nix
index 990cead42bab..57f65f5cb920 100644
--- a/pkgs/development/python-modules/jaraco-path/default.nix
+++ b/pkgs/development/python-modules/jaraco-path/default.nix
@@ -24,24 +24,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "jaraco.path" ];
 
-  dependencies = lib.optionals stdenv.hostPlatform.isDarwin [
-    pyobjc-framework-Cocoa
-  ];
-
-  # Depend on pyobjc-framework-Cocoa on macOS
-  # https://github.com/jaraco/jaraco.path/pull/10
-  patches = [
-    ./darwin-pyobjc-framework-Cocoa.patch
-  ];
-
   nativeCheckInputs = [ pytestCheckHook ];
 
-  # test_is_hidden_Darwin assumes ~/Library exists and is hidden, which is not
-  # true in the Nix build sandbox.
-  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
-    "test_is_hidden_Darwin"
-  ];
-
   meta = {
     changelog = "https://github.com/jaraco/jaraco.path/blob/${src.tag}/NEWS.rst";
     description = "Miscellaneous path functions";
@@ -50,3 +34,17 @@ buildPythonPackage rec {
     maintainers = with lib.maintainers; [ dotlambda ];
   };
 }
+// lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+  dependencies = [
+    pyobjc-framework-Cocoa
+  ];
+
+  patches = [
+    ./darwin-pyobjc-framework-Cocoa.patch
+  ];
+
+  # test_is_hidden_Darwin assumes ~/Library exists and is hidden.
+  disabledTests = [
+    "test_is_hidden_Darwin"
+  ];
+}
