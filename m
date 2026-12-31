From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.flot: init at 0.7.3
Date: Thu, 31 Dec 2026 13:29:13 +0000
Message-ID: <609829.patch.c1c7c6a856bd@nixpkgs.nixlore.dev>
In-Reply-To: <609829@nixpkgs.nixlore.dev>
References: <609829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609829/commits/c1c7c6a856bd37a62d998dc3f4c92dc82c339d45
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../python-modules/flot/default.nix           | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/flot/default.nix

diff --git a/pkgs/development/python-modules/flot/default.nix b/pkgs/development/python-modules/flot/default.nix
new file mode 100644
index 000000000000..bae063a91c58
--- /dev/null
+++ b/pkgs/development/python-modules/flot/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+  tomli,
+  pytestCheckHook,
+  responses,
+  testpath,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "flot";
+  version = "0.7.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-9tHp8qEfopDsyvfxUYBQUDWG9m6W4gIwYogcQQijxsw=";
+  };
+
+  preBuild = ''
+    export PYTHONPATH="$PWD''${PYTHONPATH:+:$PYTHONPATH}"
+  '';
+
+  pypaBuildFlags = [ "--skip-dependency-check" ];
+
+  dependencies = lib.optionals (pythonOlder "3.11") [
+    tomli
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    responses
+    testpath
+    tomli
+  ];
+
+  disabledTests = [
+    # Expects source directory to be named "flot"
+    "test_editable"
+  ];
+
+  pythonImportsCheck = [ "flot" ];
+
+  meta = {
+    description = "Simple tool to easily build multiple packages from a single repo";
+    homepage = "https://github.com/aboutcode-org/flot";
+    license = with lib.licenses; [
+      bsd3
+      bsd2
+    ];
+    maintainers = [ ];
+    teams = with lib.teams; [ ngi ];
+    mainProgram = "flot";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7eeb23414591..1d2b5317a7b5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6575,6 +6575,8 @@ self: super: with self; {
 
   floret = callPackage ../development/python-modules/floret { };
 
+  flot = callPackage ../development/python-modules/flot { };
+
   flow-it-api = callPackage ../development/python-modules/flow-it-api { };
 
   flow-record = callPackage ../development/python-modules/flow-record { };
