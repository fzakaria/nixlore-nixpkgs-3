From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] pkgs/python/mk-python-derivation: move constant lists to higher scope
Date: Tue, 24 Nov 2026 19:50:35 +0000
Message-ID: <592689.patch.3ae63e589f01@nixpkgs.nixlore.dev>
In-Reply-To: <592689@nixpkgs.nixlore.dev>
References: <592689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592689/commits/3ae63e589f01ac1b71c0d1b11a2fd338eeeb07a0
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python/mk-python-derivation.nix           | 183 ++++++++++--------
 1 file changed, 107 insertions(+), 76 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 6d04181b847b..b5f7cb7f21e8 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -104,6 +104,72 @@ let
   bootstrappedRuntimeDepsCheckHook = pythonRuntimeDepsCheckHook.override {
     inherit (python.pythonOnBuildForHost.pkgs.bootstrap) packaging;
   };
+
+  # By creating these lists in a higher scope, we prevent the need to allocate
+  # them for every individual python package
+  defaultNativeBuildInputs = [
+    python
+    wrapPython
+    ensureNewerSourcesForZipFilesHook # move to wheel installer (pip) or builder (setuptools, flit, ...)?
+    pythonRemoveTestsDirHook
+  ];
+  catchConflictHooks = [
+    pythonCatchConflictsHook
+  ];
+  relaxBuildSystemHooks = [
+    pythonRelaxBuildSystemHook
+  ];
+  relaxDepsHooks = [
+    pythonRelaxDepsHook
+  ];
+  removeBytecodeHooks = [
+    pythonRemoveBinBytecodeHook
+  ];
+  zipInputs = [
+    unzip
+  ];
+  setupToolsFormatHooks = [
+    setuptoolsBuildHook
+  ];
+  pyprojectFormatHooks = [
+    pypaBuildHook
+    pythonRuntimeDepsCheckHook
+  ];
+  bootstrappedPyprojectFormatHooks = [
+    bootstrappedPypaBuildHook
+    bootstrappedRuntimeDepsCheckHook
+  ];
+  wheelFormatHooks = [
+    wheelUnpackHook
+    pythonRuntimeDepsCheckHook
+  ];
+  bootstrappedWheelFormatHooks = [
+    wheelUnpackHook
+    bootstrappedRuntimeDepsCheckHook
+  ];
+  eggFormatHooks = [
+    eggUnpackHook
+    eggBuildHook
+    eggInstallHook
+  ];
+  pypaFormatHooks = [
+    pypaInstallHook
+  ];
+  bootstrappedPypaFormatHooks = [
+    bootstrappedPypaInstallHook
+  ];
+  importsCheckHooks = [
+    pythonImportsCheckHook
+  ];
+  metadataCheckHooks = [
+    pythonMetadataCheckHook
+  ];
+  namespaceHooks = [
+    pythonNamespacesHook
+  ];
+  withDistHooks = [
+    pythonOutputDistHook
+  ];
 in
 
 lib.extendMkDerivation {
@@ -288,89 +354,54 @@ lib.extendMkDerivation {
       isSetuptoolsDependency = isSetuptoolsDependency' (finalAttrs.pname or null);
 
       name = namePrefix + attrs.name or "${finalAttrs.pname}-${finalAttrs.version}";
-
-      runtimeDepsCheckHook =
-        if isBootstrapPackage then bootstrappedRuntimeDepsCheckHook else pythonRuntimeDepsCheckHook;
     in
     {
       inherit name;
 
       inherit catchConflicts;
 
-      nativeBuildInputs = [
-        python
-        wrapPython
-        ensureNewerSourcesForZipFilesHook # move to wheel installer (pip) or builder (setuptools, flit, ...)?
-        pythonRemoveTestsDirHook
-      ]
-      ++ optionals (finalAttrs.catchConflicts && !isBootstrapPackage && !isSetuptoolsDependency) [
-        #
-        # 1. When building a package that is also part of the bootstrap chain, we
-        #    must ignore conflicts after installation, because there will be one with
-        #    the package in the bootstrap.
-        #
-        # 2. When a package is a dependency of setuptools, we must ignore conflicts
-        #    because the hook that checks for conflicts uses setuptools.
-        #
-        pythonCatchConflictsHook
-      ]
-      ++
-        optionals
-          (
-            finalAttrs.pythonRelaxBuildSystem or [ ] != [ ] || finalAttrs.pythonRemoveBuildSystem or [ ] != [ ]
-          )
-          [
-            pythonRelaxBuildSystemHook
-          ]
-      ++
-        optionals (finalAttrs.pythonRelaxDeps or [ ] != [ ] || finalAttrs.pythonRemoveDeps or [ ] != [ ])
-          [
-            pythonRelaxDepsHook
-          ]
-      ++ optionals removeBinBytecode [
-        pythonRemoveBinBytecodeHook
-      ]
-      ++ optionals (attrs ? src.name && hasZipSuffix attrs.src.name) [
-        unzip
-      ]
-      ++ optionals (format' == "setuptools") [
-        setuptoolsBuildHook
-      ]
-      ++ optionals (format' == "pyproject") [
-        (if isBootstrapPackage then bootstrappedPypaBuildHook else pypaBuildHook)
-        runtimeDepsCheckHook
-      ]
-      ++ optionals (format' == "wheel") [
-        wheelUnpackHook
-        runtimeDepsCheckHook
-      ]
-      ++ optionals (format' == "egg") [
-        eggUnpackHook
-        eggBuildHook
-        eggInstallHook
-      ]
-      ++ optionals (format' != "other") [
-        (if isBootstrapInstallPackage then bootstrappedPypaInstallHook else pypaInstallHook)
-      ]
-      ++ optionals (stdenv.buildPlatform == stdenv.hostPlatform) [
+      nativeBuildInputs =
+        defaultNativeBuildInputs
+        ++ optionals (
+          # 1. When building a package that is also part of the bootstrap chain, we
+          #    must ignore conflicts after installation, because there will be one with
+          #    the package in the bootstrap.
+          #
+          # 2. When a package is a dependency of setuptools, we must ignore conflicts
+          #    because the hook that checks for conflicts uses setuptools.
+          finalAttrs.catchConflicts && !isBootstrapPackage && !isSetuptoolsDependency
+        ) catchConflictHooks
+        ++ optionals (
+          finalAttrs.pythonRelaxBuildSystem or [ ] != [ ] || finalAttrs.pythonRemoveBuildSystem or [ ] != [ ]
+        ) relaxBuildSystemHooks
+        ++ optionals (
+          finalAttrs.pythonRelaxDeps or [ ] != [ ] || finalAttrs.pythonRemoveDeps or [ ] != [ ]
+        ) relaxDepsHooks
+        ++ optionals removeBinBytecode removeBytecodeHooks
+        ++ optionals (attrs ? src.name && hasZipSuffix attrs.src.name) zipInputs
+        ++ optionals (format' == "setuptools") setupToolsFormatHooks
+        ++ optionals (format' == "pyproject") (
+          if isBootstrapPackage then bootstrappedPyprojectFormatHooks else pyprojectFormatHooks
+        )
+        ++ optionals (format' == "wheel") (
+          if isBootstrapPackage then bootstrappedWheelFormatHooks else wheelFormatHooks
+        )
+        ++ optionals (format' == "egg") eggFormatHooks
+        ++ optionals (format' != "other") (
+          if isBootstrapInstallPackage then bootstrappedPypaFormatHooks else pypaFormatHooks
+        )
         # This is a test, however, it should be ran independent of the checkPhase and checkInputs
-        pythonImportsCheckHook
-      ]
-      ++
-        optionals
-          (finalAttrs ? pname && finalAttrs ? version && !isBootstrapPackage && pyproject != false)
-          [
-            pythonMetadataCheckHook
-          ]
-      ++ optionals (python.pythonAtLeast "3.3") [
-        # Optionally enforce PEP420 for python3
-        pythonNamespacesHook
-      ]
-      ++ optionals withDistOutput [
-        pythonOutputDistHook
-      ]
-      ++ nativeBuildInputs
-      ++ getFinalPassthru "build-system";
+        ++ optionals (stdenv.buildPlatform == stdenv.hostPlatform) importsCheckHooks
+        ++ optionals (
+          finalAttrs ? pname && finalAttrs ? version && !isBootstrapPackage && pyproject != false
+        ) metadataCheckHooks
+        ++ optionals (
+          # Optionally enforce PEP420 for python3
+          python.pythonAtLeast "3.3"
+        ) namespaceHooks
+        ++ optionals withDistOutput withDistHooks
+        ++ nativeBuildInputs
+        ++ getFinalPassthru "build-system";
 
       buildInputs = validatePythonMatches "buildInputs" (buildInputs ++ pythonPath);
 
