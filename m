From: "Nazar Vinnichuk" <nazar@vinnich.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.modal: 1.6.2 -> 1.7.1
Date: Sat, 26 Dec 2026 20:14:16 +0000
Message-ID: <607750.patch.af8c1a40e4b5@nixpkgs.nixlore.dev>
In-Reply-To: <607750@nixpkgs.nixlore.dev>
References: <607750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607750/commits/af8c1a40e4b50023b4ad37f054bf1a77aba88af7
X-GitHub-Login: Kharacternyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226201416.KAWVGd0f2dY_GIdjIYCJ3z3gxtSUjouMkedyUNym5N0@z>

---
 pkgs/by-name/mo/modal/package.nix             |  8 ++-
 .../python-modules/modal/default.nix          | 53 +++++++++++--------
 pkgs/top-level/python-packages.nix            |  4 +-
 3 files changed, 42 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/mo/modal/package.nix b/pkgs/by-name/mo/modal/package.nix
index 40f1008f2f06..05fb27f355e8 100644
--- a/pkgs/by-name/mo/modal/package.nix
+++ b/pkgs/by-name/mo/modal/package.nix
@@ -1 +1,7 @@
-{ python3Packages }: with python3Packages; toPythonApplication modal
+{ lib, python3Packages }:
+
+python3Packages.toPythonApplication (
+  python3Packages.modal.overridePythonAttrs (oldAttrs: {
+    dependencies = oldAttrs.dependencies ++ (lib.concatAttrValues oldAttrs.optional-dependencies);
+  })
+)
diff --git a/pkgs/development/python-modules/modal/default.nix b/pkgs/development/python-modules/modal/default.nix
index a1f66bf3115e..99aa1f382375 100644
--- a/pkgs/development/python-modules/modal/default.nix
+++ b/pkgs/development/python-modules/modal/default.nix
@@ -29,13 +29,19 @@
   typing-extensions,
   watchfiles,
 
+  # optional-dependencies
+  # api-proxy-support:
+  aiohttp-socks,
+  python-socks,
+  # oauth:
+  pyjwt,
+
   # tests
   fastapi,
   fetchFromGitHub,
   flaky,
   httpx,
   mypy,
-  pyjwt,
   pytest-asyncio,
   pytest-env,
   pytest-markdown-docs,
@@ -43,19 +49,20 @@
   pytestCheckHook,
   python-dotenv,
   six,
+  tzdata,
   versionCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "modal";
-  version = "1.6.2";
+  version = "1.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "modal-labs";
     repo = "modal-client";
     tag = "py/v${finalAttrs.version}";
-    hash = "sha256-Tg1VvCKuDWuF67bfUtKadat2eVZAXru5g17aXLnwR8U=";
+    hash = "sha256-M1UKp11S9oazCaMOzgFrdP17gze2k2ZwGGOs/bmMMik=";
   };
   sourceRoot = "${finalAttrs.src.name}/py";
 
@@ -63,22 +70,17 @@ buildPythonPackage (finalAttrs: {
     # On Python 3.14 (deferred annotations), `list` resolves to the classes' own `list` methods,
     # which breaks `inv type-stubs`
     ''
-      substituteInPlace modal/sandbox/_sandbox.py \
-        --replace-fail \
-          "import asyncio" \
-          "import asyncio, builtins" \
-        --replace-fail \
-          "-> list[tuple[str, str]]:" \
-          "-> builtins.list[tuple[str, str]]:"
       substituteInPlace modal/_workspace.py \
         --replace-fail \
           "-> list[ServiceUserInfo]:" \
           "-> builtins.list[ServiceUserInfo]:"
-    ''
-    + ''
+      substituteInPlace modal/sandbox/_sandbox.py \
+        --replace-fail "import json" $'import builtins\nimport json' \
+        --replace-fail "gpu: str | list[str]" "gpu: str | builtins.list[str]"
+
       patchShebangs protoc_plugin/plugin.py
       inv protoc
-      inv type-stubs
+      inv type-stubs --verbose
     '';
 
   build-system = [
@@ -113,12 +115,22 @@ buildPythonPackage (finalAttrs: {
     watchfiles
   ];
 
+  optional-dependencies = {
+    api-proxy-support = [
+      aiohttp-socks
+      python-socks
+    ];
+    oauth = [
+      pyjwt
+    ]
+    ++ pyjwt.passthru.optional-dependencies.crypto;
+  };
+
   nativeCheckInputs = [
     fastapi
     flaky
     httpx
     mypy
-    pyjwt
     pytest-asyncio
     pytest-env
     pytest-markdown-docs
@@ -126,8 +138,10 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
     python-dotenv
     six
+    tzdata
     versionCheckHook
-  ];
+  ]
+  ++ (lib.concatAttrValues finalAttrs.passthru.optional-dependencies);
 
   preInstall = ''
     rm -rf build/lib/modal/skills
@@ -149,17 +163,14 @@ buildPythonPackage (finalAttrs: {
 
     # Fails due to "Jupyter is migrating its paths to use standard platformdirs"
     "test/notebook_test.py"
+
+    # A yet unused nested project
+    "synchronicity2/"
   ];
   disabledTests = [
     # Non-deterministic
     "test_queue_blocking_put"
 
-    # try to hit modal servers
-    "test_blob_upload_uses_proxy"
-    "test_grpc_control_plane_uses_prox"
-    "test_grpc_task_command_router_uses_proxy"
-    "test_socks5_proxy_via_all_proxy"
-
     # flaky
     "test_process_fork"
   ];
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bdc16da8542b..be4ed5d98ea6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11445,7 +11445,9 @@ self: super: with self; {
 
   mockupdb = callPackage ../development/python-modules/mockupdb { };
 
-  modal = callPackage ../development/python-modules/modal { };
+  modal = callPackage ../development/python-modules/modal {
+    inherit (pkgs) tzdata;
+  };
 
   modbus-connection = callPackage ../development/python-modules/modbus-connection { };
 
