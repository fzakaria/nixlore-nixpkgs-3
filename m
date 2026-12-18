From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.jaraco-path: avoid rebuilds on non-darwin platforms
Date: Fri, 18 Dec 2026 02:28:23 +0000
Message-ID: <604032.patch.132b03d036c8@nixpkgs.nixlore.dev>
In-Reply-To: <604032@nixpkgs.nixlore.dev>
References: <604032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604032/commits/132b03d036c8d91176e1dc54abf5190506098a4d
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jaraco-path/default.nix    | 87 ++++++++++---------
 1 file changed, 45 insertions(+), 42 deletions(-)

diff --git a/pkgs/development/python-modules/jaraco-path/default.nix b/pkgs/development/python-modules/jaraco-path/default.nix
index 990cead42bab..8a22a88de266 100644
--- a/pkgs/development/python-modules/jaraco-path/default.nix
+++ b/pkgs/development/python-modules/jaraco-path/default.nix
@@ -8,45 +8,48 @@
   stdenv,
 }:
 
-buildPythonPackage rec {
-  pname = "jaraco-path";
-  version = "3.7.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "jaraco";
-    repo = "jaraco.path";
-    tag = "v${version}";
-    hash = "sha256-uLkNMhB7aeDJ3fF0Ynjd8MD6+CTKKH8vsB5cH9RPcok=";
-  };
-
-  build-system = [ setuptools-scm ];
-
-  pythonImportsCheck = [ "jaraco.path" ];
-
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
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  # test_is_hidden_Darwin assumes ~/Library exists and is hidden, which is not
-  # true in the Nix build sandbox.
-  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
-    "test_is_hidden_Darwin"
-  ];
-
-  meta = {
-    changelog = "https://github.com/jaraco/jaraco.path/blob/${src.tag}/NEWS.rst";
-    description = "Miscellaneous path functions";
-    homepage = "https://github.com/jaraco/jaraco.path";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dotlambda ];
-  };
-}
+buildPythonPackage (
+  rec {
+    pname = "jaraco-path";
+    version = "3.7.2";
+    pyproject = true;
+
+    src = fetchFromGitHub {
+      owner = "jaraco";
+      repo = "jaraco.path";
+      tag = "v${version}";
+      hash = "sha256-uLkNMhB7aeDJ3fF0Ynjd8MD6+CTKKH8vsB5cH9RPcok=";
+    };
+
+    build-system = [ setuptools-scm ];
+
+    pythonImportsCheck = [ "jaraco.path" ];
+
+    nativeCheckInputs = [ pytestCheckHook ];
+
+    meta = {
+      changelog = "https://github.com/jaraco/jaraco.path/blob/${src.tag}/NEWS.rst";
+      description = "Miscellaneous path functions";
+      homepage = "https://github.com/jaraco/jaraco.path";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [ dotlambda ];
+    };
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    dependencies = [
+      pyobjc-framework-Cocoa
+    ];
+
+    # Depend on pyobjc-framework-Cocoa on macOS
+    # https://github.com/jaraco/jaraco.path/pull/10
+    patches = [
+      ./darwin-pyobjc-framework-Cocoa.patch
+    ];
+
+    # test_is_hidden_Darwin assumes ~/Library exists and is hidden, which is not
+    # true in the Nix build sandbox.
+    disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+      "test_is_hidden_Darwin"
+    ];
+  }
+)
