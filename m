From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/23] Move buildAzurePackage to to let binding
Date: Fri, 21 Jun 2019 11:38:30 +0000
Message-ID: <63612.patch.9762e866ce01@nixpkgs.nixlore.dev>
In-Reply-To: <63612@nixpkgs.nixlore.dev>
References: <63612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63612/commits/9762e866ce0123180eb2006bf7cde5655178fc0e
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 56 ++++++++++++++----------------
 1 file changed, 27 insertions(+), 29 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 99d073a05f61..80fa60a37425 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -101,6 +101,30 @@ let
   disabledIf = x: drv:
     if x then throw "${removePythonPrefix (drv.pname or drv.name)} not supported for interpreter ${python.executable}" else drv;
 
+  buildAzureNamespacePythonPackage = namespaces: attrs:
+    let
+      # namespaceDirs [ "azure" "cli" "mgmt" ] -> [ "azure" "azure/cli" "azure/cli/mgmt"]
+      namespaceDirs = pkgs.lib.foldl (accum: namespace:
+      ( let next = if accum == [] then namespace else (last accum) + "/" + namespace;
+        in accum ++ [ next ])
+      ) [] namespaces;
+    in
+      buildPythonPackage (attrs // {
+        postPatch = ''
+          sed -i '/namespace-package/d' setup.cfg
+          rm -f azure_bdist_wheel.py
+        '';
+        postInstall =
+          if isPy3k then pkgs.lib.concatMapStrings
+            (namespace: ''rm -f "$out/${python.sitePackages}/${namespace}/__init__.py";'')
+            namespaceDirs
+          else pkgs.lib.concatMapStrings
+            (namespace: ''
+              echo "__path__ = __import__('pkgutil').extend_path(__path__, __name__)" \
+                > "$out/${python.sitePackages}/${namespace}/__init__.py"; '')
+            namespaceDirs;
+      });
+
 in {
 
   inherit (python.passthru) isPy27 isPy33 isPy34 isPy35 isPy36 isPy37 isPy3k isPyPy pythonAtLeast pythonOlder;
@@ -234,37 +258,11 @@ in {
     withPython = true;
   });
 
-  buildAzureNamespacePythonPackage =
-    let
-      # namespaceDirs [ "azure" "cli" "mgmt" ] -> [ "azure" "azure/cli" "azure/cli/mgmt"]
-      # would be cleaner if we had lib.foldl1
-      namespaceDirs = namespaces: (pkgs.lib.foldl (accum: namespace:
-      ( let next = if accum.fst == "" then namespace else accum.fst + "/" + namespace;
-        in { fst = next; snd = accum.snd ++ [ next ]; })
-      ) { fst = ""; snd = []; } namespaces).snd;
-    in
-      namespaces: attrs: buildPythonPackage (attrs // {
-        # GNU+BSD sed friendly inplace command
-        postPatch = ''
-          sed '/namespace-package/d' setup.cfg > setup.cfg
-          rm -f azure_bdist_wheel.py
-        '';
-      postInstall =
-        if isPy3k then pkgs.lib.concatMapStrings
-          (namespace: ''rm -f "$out/${python.sitePackages}/${namespace}/__init__.py";'')
-          (namespaceDirs namespaces)
-        else pkgs.lib.concatMapStrings
-          (namespace: ''
-            echo "__path__ = __import__('pkgutil').extend_path(__path__, __name__)" \
-              > "$out/${python.sitePackages}/${namespace}/__init__.py"; '')
-          (namespaceDirs namespaces);
-      });
-
-  buildAzurePythonPackage         = self.buildAzureNamespacePythonPackage [ "azure" ];
+  buildAzurePythonPackage         = buildAzureNamespacePythonPackage [ "azure" ];
 
-  buildAzureCosmosdbPythonPackage = self.buildAzureNamespacePythonPackage [ "azure" "cosmosdb" ];
+  buildAzureCosmosdbPythonPackage = buildAzureNamespacePythonPackage [ "azure" "cosmosdb" ];
 
-  buildAzureMgmtPythonPackage     = self.buildAzureNamespacePythonPackage [ "azure" "mgmt" ];
+  buildAzureMgmtPythonPackage     = buildAzureNamespacePythonPackage [ "azure" "mgmt" ];
 
   azure-applicationinsights = callPackage ../development/python-modules/azure-applicationinsights { };
 
