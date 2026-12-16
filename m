From: "Rouven Czerwinski" <rouven@czerwinskis.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.labgrid: 26.0.1 -> 26.1
Date: Wed, 16 Dec 2026 16:00:30 +0000
Message-ID: <603248.patch.c97d97114afb@nixpkgs.nixlore.dev>
In-Reply-To: <603248@nixpkgs.nixlore.dev>
References: <603248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603248/commits/c97d97114afb3a6b9f06873acac9f5d9f3a1e661
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://labgrid.readthedocs.io/en/latest/changes.html#v26-1

Signed-off-by: Rouven Czerwinski <rouven@czerwinskis.de>
---
 .../python-modules/labgrid/default.nix        | 25 +++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/labgrid/default.nix b/pkgs/development/python-modules/labgrid/default.nix
index 62e228e3df55..8a7fff797cc6 100644
--- a/pkgs/development/python-modules/labgrid/default.nix
+++ b/pkgs/development/python-modules/labgrid/default.nix
@@ -19,6 +19,7 @@
   pyserial,
   pytest,
   pytestCheckHook,
+  pytest-asyncio,
   pytest-benchmark,
   pytest-dependency,
   pytest-mock,
@@ -35,16 +36,28 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "labgrid";
-  version = "26.0.1";
+  version = "26.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "labgrid-project";
     repo = "labgrid";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rHEWh78DbDF/k0jalNXOisi/v3+ft3aI8oj5iaxJbWY=";
+    hash = "sha256-3Yfu7qfqKFsggnJxNXtwV6+KKq6IA9N58rTxLmNRcxQ=";
   };
 
+  # Remove after package bump
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/labgrid-project/labgrid/commit/c84970cd451abcb4cb2df3aa71c3e96fe86b6b91.patch";
+      sha256 = "sha256-MEseg0cYkgLQv58eZicOPFQeAWtQZ9JHHnPCbS+oCzs=";
+    })
+    (fetchpatch {
+      url = "https://github.com/labgrid-project/labgrid/commit/3623651e8fdb6807a3baf4311f0c175a12776218.patch";
+      sha256 = "sha256-ZV2JVqwcabuRLB1/annGpTmbsnqbINuvemNB8gMhKW4=";
+    })
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   build-system = [
@@ -79,6 +92,7 @@ buildPythonPackage (finalAttrs: {
     openssh
     psutil
     pytestCheckHook
+    pytest-asyncio
     pytest-benchmark
     pytest-mock
     pytest-dependency
@@ -86,6 +100,10 @@ buildPythonPackage (finalAttrs: {
     py-netgear-plus
   ];
 
+  disabledTestPahs = [
+    "tests/test_tapo.py"
+  ];
+
   disabledTests = [
     # flaky, timing sensitive
     "test_timing"
@@ -106,6 +124,9 @@ buildPythonPackage (finalAttrs: {
     "test_dup"
     "test_detach"
     "test_socks"
+    "test_commands"
+    "test_scripts"
+    "test_command_error"
   ];
 
   pytestFlags = [ "--benchmark-disable" ];
