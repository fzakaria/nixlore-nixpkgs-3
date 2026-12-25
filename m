From: "Benno Bielmeier" <nix@bbenno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] whatsapp-chat-exporter: 0.13.1 -> 0.14.0
Date: Fri, 25 Dec 2026 22:07:02 +0000
Message-ID: <607413.patch.fdc27c8c7e68@nixpkgs.nixlore.dev>
In-Reply-To: <607413@nixpkgs.nixlore.dev>
References: <607413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607413/commits/fdc27c8c7e6864b2ba1be77d8f5a04257300c5f1
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/KnugiHK/Whatsapp-Chat-Exporter/releases/tag/0.14.0
Assisted-by: Claude Code (Claude Sonnet 5.6)
---
 .../wh/whatsapp-chat-exporter/package.nix     | 63 ++++++++++++++-----
 1 file changed, 46 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/wh/whatsapp-chat-exporter/package.nix b/pkgs/by-name/wh/whatsapp-chat-exporter/package.nix
index 015b5e0be079..9d2adbb0dd39 100644
--- a/pkgs/by-name/wh/whatsapp-chat-exporter/package.nix
+++ b/pkgs/by-name/wh/whatsapp-chat-exporter/package.nix
@@ -2,43 +2,72 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  addBinToPathHook,
+  versionCheckHook,
   nix-update-script,
 }:
 
-let
-  version = "0.13.1";
-in
-python3Packages.buildPythonApplication {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "whatsapp-chat-exporter";
-  inherit version;
+  version = "0.14.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "KnugiHK";
     repo = "Whatsapp-Chat-Exporter";
-    tag = version;
-    hash = "sha256-XRDvXYV4RWSjFkVW1JEA2JkwddgJP1ZE+RgB/WP7PLM=";
+    tag = finalAttrs.version;
+    hash = "sha256-d/8M2ICQyaL4dWsn9eyn+Oo1aT2QUJY4JgmueT/Rd30=";
   };
 
   build-system = with python3Packages; [ setuptools ];
 
-  dependencies = with python3Packages; [
-    bleach
-    javaobj-py3
-    jinja2
-    pycryptodome
-    tqdm
+  dependencies =
+    with python3Packages;
+    [
+      jinja2
+      tqdm
+    ]
+    ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  nativeCheckInputs = [
+    addBinToPathHook
+    versionCheckHook
+  ]
+  ++ (with python3Packages; [
+    beautifulsoup4
+    pytestCheckHook
+  ]);
+
+  disabledTestPaths = [
+    # requires Nuitka to produce a onefile binary
+    "tests/test_nuitka_binary.py"
   ];
 
-  passthru.updateScript = nix-update-script { };
+  pythonImportsCheck = [ "Whatsapp_Chat_Exporter" ];
+
+  versionCheckProgramArg = "--help";
+
+  passthru = {
+    optional-dependencies = with python3Packages; {
+      android_backup = [
+        javaobj-py3
+        pycryptodome
+      ];
+      media_timestamp = [
+        piexif
+        pillow
+      ];
+    };
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     homepage = "https://github.com/KnugiHK/Whatsapp-Chat-Exporter";
     description = "WhatsApp database parser";
-    changelog = "https://github.com/KnugiHK/Whatsapp-Chat-Exporter/releases/tag/${version}";
+    changelog = "https://github.com/KnugiHK/Whatsapp-Chat-Exporter/releases/tag/${finalAttrs.version}";
     longDescription = ''
       A customizable Android and iPhone WhatsApp database parser that will give
-      you the history of your WhatsApp conversations inHTML and JSON. Android
+      you the history of your WhatsApp conversations in HTML and JSON. Android
       Backup Crypt12, Crypt14 and Crypt15 supported.
     '';
     license = lib.licenses.mit;
@@ -47,4 +76,4 @@ python3Packages.buildPythonApplication {
       bbenno
     ];
   };
-}
+})
