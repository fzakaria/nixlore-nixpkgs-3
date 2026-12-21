From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dprint-plugins: build from source
Date: Mon, 21 Dec 2026 06:16:23 +0000
Message-ID: <605357.patch.f5472671ecf6@nixpkgs.nixlore.dev>
In-Reply-To: <605357@nixpkgs.nixlore.dev>
References: <605357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605357/commits/f5472671ecf6be7d7a3f40ad70f6176ad2c098e8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates biome, mago, and oxc to versions where upstreams add Cargo.lock
files:
- dprint-plugin-biome: 0.13.0 -> 0.16.2
- dprint-plugin-mago: 0.0.1 -> 0.47.0
- dprint-plugin-oxc: 0.2.0 -> 0.56.0

Co-authored-by: Daniel Lazaro <git@dlazaro.ca>
Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit 745a9e35db78f875b0fc994185442cfa69536f2c)
---
 pkgs/by-name/dp/dprint/plugins/default.nix    | 163 ++++++++----
 .../dp/dprint/plugins/dprint-plugin-biome.nix |   8 +-
 .../plugins/dprint-plugin-dockerfile.nix      |   8 +-
 .../dp/dprint/plugins/dprint-plugin-json.nix  |   8 +-
 .../dprint/plugins/dprint-plugin-jupyter.nix  |   8 +-
 .../dp/dprint/plugins/dprint-plugin-mago.nix  |   9 +-
 .../dprint/plugins/dprint-plugin-markdown.nix |   8 +-
 .../dp/dprint/plugins/dprint-plugin-oxc.nix   |   8 +-
 .../dp/dprint/plugins/dprint-plugin-ruff.nix  |   8 +-
 .../dp/dprint/plugins/dprint-plugin-toml.nix  |   8 +-
 .../plugins/dprint-plugin-typescript.nix      |   8 +-
 .../dp/dprint/plugins/g-plane-malva.nix       |   8 +-
 .../dp/dprint/plugins/g-plane-markup_fmt.nix  |   8 +-
 .../dprint/plugins/g-plane-pretty_graphql.nix |   8 +-
 .../dp/dprint/plugins/g-plane-pretty_yaml.nix |   8 +-
 pkgs/by-name/dp/dprint/plugins/plugins.json   | 138 +++++++---
 .../dp/dprint/plugins/update-plugins.py       | 247 ++++++++++--------
 17 files changed, 437 insertions(+), 224 deletions(-)

diff --git a/pkgs/by-name/dp/dprint/plugins/default.nix b/pkgs/by-name/dp/dprint/plugins/default.nix
index e57144a01794..3210672b6018 100644
--- a/pkgs/by-name/dp/dprint/plugins/default.nix
+++ b/pkgs/by-name/dp/dprint/plugins/default.nix
@@ -2,12 +2,33 @@
   lib,
   fetchurl,
   stdenv,
+  fetchFromGitHub,
+  rustPlatform,
   dprint,
   writableTmpDirAsHomeHook,
   callPackage,
 }:
 let
   pluginsData = builtins.fromJSON (builtins.readFile ./plugins.json);
+  defaultRustPlatform = rustPlatform;
+
+  commonInstallCheck = {
+    doInstallCheck = true;
+    nativeInstallCheckInputs = [
+      dprint
+      writableTmpDirAsHomeHook
+    ];
+    # Prevent schema unmatching errors
+    # See https://github.com/NixOS/nixpkgs/pull/369415#issuecomment-2566112144 for detail
+    installCheckPhase = ''
+      runHook preInstallCheck
+
+      mkdir empty && cd empty
+      dprint check --allow-no-files --config-discovery=false --plugins "$out/plugin.wasm"
+
+      runHook postInstallCheck
+    '';
+  };
 
   mkDprintPlugin =
     {
@@ -21,66 +42,100 @@ let
       license ? lib.licenses.mit,
       maintainers ? [ lib.maintainers.phanirithvij ],
     }:
-    stdenv.mkDerivation (finalAttrs: {
-      inherit pname version;
-      src = fetchurl { inherit url hash; };
-      dontUnpack = true;
-      meta = {
-        inherit description license maintainers;
-      };
-      /*
-        in the dprint configuration
-        dprint expects a plugin path to end with .wasm extension
-
-        for auto update with nixpkgs-update to work
-        we cannot have .wasm extension at the end in the nix store path
-      */
-      buildPhase = ''
-        mkdir -p $out
-        cp $src $out/plugin.wasm
-      '';
-      doInstallCheck = true;
-      nativeInstallCheckInputs = [
-        dprint
-        writableTmpDirAsHomeHook
-      ];
-      # Prevent schema unmatching errors
-      # See https://github.com/NixOS/nixpkgs/pull/369415#issuecomment-2566112144 for detail
-      installCheckPhase = ''
-        runHook preInstallCheck
-
-        mkdir empty && cd empty
-        dprint check --allow-no-files --config-discovery=false --plugins "$out/plugin.wasm"
-
-        runHook postInstallCheck
-      '';
-      passthru = {
-        updateScript = ./update-plugins.py;
-        inherit initConfig updateUrl;
-      };
-    });
-
-  mkDprintPluginFromJson =
+    stdenv.mkDerivation (
+      finalAttrs:
+      commonInstallCheck
+      // {
+        inherit pname version;
+        src = fetchurl { inherit url hash; };
+        dontUnpack = true;
+        meta = {
+          inherit description license maintainers;
+        };
+        /*
+          in the dprint configuration
+          dprint expects a plugin path to end with .wasm extension
+
+          for auto update with nixpkgs-update to work
+          we cannot have .wasm extension at the end in the nix store path
+        */
+        buildPhase = ''
+          mkdir -p $out
+          cp $src $out/plugin.wasm
+        '';
+        passthru = {
+          updateScript = ./update-plugins.py;
+          inherit initConfig updateUrl;
+        };
+      }
+    );
+
+  mkDprintRustPlugin =
     {
       pname,
+      cargoBuildFlags ? [ ],
+      rustPlatform ? defaultRustPlatform,
       ...
     }@args:
     let
       data = pluginsData.${pname} or (throw "Plugin ${pname} not found in plugins.json");
       pos = builtins.unsafeGetAttrPos "pname" args;
     in
-    (mkDprintPlugin {
-      inherit pname;
-      inherit (data)
-        url
-        hash
-        version
-        description
-        initConfig
-        updateUrl
-        ;
-    }).overrideAttrs
-      (_: { inherit pos; } // removeAttrs args [ "pname" ]);
+    rustPlatform.buildRustPackage (
+      commonInstallCheck
+      // {
+        inherit pname cargoBuildFlags pos;
+        version = data.version;
+
+        src = fetchFromGitHub {
+          owner = data.owner;
+          repo = data.repo;
+          rev = data.rev;
+          hash = data.hash;
+        };
+        cargoHash = data.cargoHash;
+
+        /*
+          in the dprint configuration
+          dprint expects a plugin path to end with .wasm extension
+
+          for auto update with nixpkgs-update to work
+          we cannot have .wasm extension at the end in the nix store path
+        */
+        buildPhase = ''
+          runHook preBuild
+          cargo build --release --offline -j "$NIX_BUILD_CORES" --target wasm32-unknown-unknown ${lib.escapeShellArgs cargoBuildFlags}
+          runHook postBuild
+        '';
+
+        installPhase = ''
+          runHook preInstall
+          mkdir -p $out
+          cp target/wasm32-unknown-unknown/release/*.wasm $out/plugin.wasm
+          runHook postInstall
+        '';
+
+        nativeBuildInputs = [ rustPlatform.rust.rustc.llvmPackages.lld ];
+
+        meta = {
+          description = data.description;
+          homepage = "https://github.com/${data.owner}/${data.repo}";
+          license = lib.licenses.mit;
+          maintainers = [ lib.maintainers.phanirithvij ];
+        };
+
+        passthru = {
+          updateScript = ./update-plugins.py;
+          initConfig = data.initConfig;
+          updateUrl = data.updateUrl;
+        };
+      }
+      // removeAttrs args [
+        "pname"
+        "cargoBuildFlags"
+        "rustPlatform"
+      ]
+    );
 
   inherit (lib)
     filterAttrs
@@ -96,7 +151,7 @@ let
   plugins = mapAttrs' (
     name: _:
     nameValuePair (removeSuffix ".nix" name) (
-      callPackage (./. + "/${name}") { mkDprintPlugin = mkDprintPluginFromJson; }
+      callPackage (./. + "/${name}") { inherit mkDprintRustPlugin; }
     )
   ) files;
 
@@ -109,4 +164,4 @@ let
   # ]
   getPluginList = cb: map (p: "${p}/plugin.wasm") (cb plugins);
 in
-plugins // { inherit mkDprintPlugin getPluginList; }
+plugins // { inherit mkDprintRustPlugin mkDprintPlugin getPluginList; }
diff --git a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-biome.nix b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-biome.nix
index 15515f9ba5ad..f39fe7f61cd6 100644
--- a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-biome.nix
+++ b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-biome.nix
@@ -1,5 +1,9 @@
-{ mkDprintPlugin }:
+{ mkDprintRustPlugin }:
 
-mkDprintPlugin {
+mkDprintRustPlugin {
   pname = "dprint-plugin-biome";
+  cargoBuildFlags = [
+    "--features"
+    "wasm"
+  ];
 }
diff --git a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-dockerfile.nix b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-dockerfile.nix
index b78dfb32bb9e..77a7caf232e0 100644
--- a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-dockerfile.nix
+++ b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-dockerfile.nix
@@ -1,5 +1,9 @@
-{ mkDprintPlugin }:
+{ mkDprintRustPlugin }:
 
-mkDprintPlugin {
+mkDprintRustPlugin {
   pname = "dprint-plugin-dockerfile";
+  cargoBuildFlags = [
+    "--features"
+    "wasm"
+  ];
 }
diff --git a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-json.nix b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-json.nix
index 8016b44467bd..a85d816481bf 100644
--- a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-json.nix
+++ b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-json.nix
@@ -1,5 +1,9 @@
-{ mkDprintPlugin }:
+{ mkDprintRustPlugin }:
 
-mkDprintPlugin {
+mkDprintRustPlugin {
   pname = "dprint-plugin-json";
+  cargoBuildFlags = [
+    "--features"
+    "wasm"
+  ];
 }
diff --git a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-jupyter.nix b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-jupyter.nix
index 9bad9670e445..c51c16d7b5da 100644
--- a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-jupyter.nix
+++ b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-jupyter.nix
@@ -1,5 +1,9 @@
-{ mkDprintPlugin }:
+{ mkDprintRustPlugin }:
 
-mkDprintPlugin {
+mkDprintRustPlugin {
   pname = "dprint-plugin-jupyter";
+  cargoBuildFlags = [
+    "--features"
+    "wasm"
+  ];
 }
diff --git a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-mago.nix b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-mago.nix
index a968faaa03a5..a93bf0247a96 100644
--- a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-mago.nix
+++ b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-mago.nix
@@ -1,5 +1,10 @@
-{ mkDprintPlugin }:
+{ mkDprintRustPlugin, rustPackages_1_100 }:
 
-mkDprintPlugin {
+mkDprintRustPlugin {
   pname = "dprint-plugin-mago";
+  rustPlatform = rustPackages_1_100.rustPlatform;
+  cargoBuildFlags = [
+    "--features"
+    "wasm"
+  ];
 }
diff --git a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-markdown.nix b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-markdown.nix
index 49f3aaba2191..8b8d71157c86 100644
--- a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-markdown.nix
+++ b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-markdown.nix
@@ -1,5 +1,9 @@
-{ mkDprintPlugin }:
+{ mkDprintRustPlugin }:
 
-mkDprintPlugin {
+mkDprintRustPlugin {
   pname = "dprint-plugin-markdown";
+  cargoBuildFlags = [
+    "--features"
+    "wasm"
+  ];
 }
diff --git a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-oxc.nix b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-oxc.nix
index a11d6d97f48f..ece68262b6cc 100644
--- a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-oxc.nix
+++ b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-oxc.nix
@@ -1,5 +1,9 @@
-{ mkDprintPlugin }:
+{ mkDprintRustPlugin }:
 
-mkDprintPlugin {
+mkDprintRustPlugin {
   pname = "dprint-plugin-oxc";
+  cargoBuildFlags = [
+    "--features"
+    "wasm"
+  ];
 }
diff --git a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-ruff.nix b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-ruff.nix
index 51be44f3d651..cd0aef98562a 100644
--- a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-ruff.nix
+++ b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-ruff.nix
@@ -1,5 +1,9 @@
-{ mkDprintPlugin }:
+{ mkDprintRustPlugin }:
 
-mkDprintPlugin {
+mkDprintRustPlugin {
   pname = "dprint-plugin-ruff";
+  cargoBuildFlags = [
+    "--features"
+    "wasm"
+  ];
 }
diff --git a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-toml.nix b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-toml.nix
index a62985a1150b..4539a57d8710 100644
--- a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-toml.nix
+++ b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-toml.nix
@@ -1,5 +1,9 @@
-{ mkDprintPlugin }:
+{ mkDprintRustPlugin }:
 
-mkDprintPlugin {
+mkDprintRustPlugin {
   pname = "dprint-plugin-toml";
+  cargoBuildFlags = [
+    "--features"
+    "wasm"
+  ];
 }
diff --git a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-typescript.nix b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-typescript.nix
index da133d42f792..1337fe01975d 100644
--- a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-typescript.nix
+++ b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-typescript.nix
@@ -1,5 +1,9 @@
-{ mkDprintPlugin }:
+{ mkDprintRustPlugin }:
 
-mkDprintPlugin {
+mkDprintRustPlugin {
   pname = "dprint-plugin-typescript";
+  cargoBuildFlags = [
+    "--features"
+    "wasm"
+  ];
 }
diff --git a/pkgs/by-name/dp/dprint/plugins/g-plane-malva.nix b/pkgs/by-name/dp/dprint/plugins/g-plane-malva.nix
index 1b461b860fa5..8399a173fc8e 100644
--- a/pkgs/by-name/dp/dprint/plugins/g-plane-malva.nix
+++ b/pkgs/by-name/dp/dprint/plugins/g-plane-malva.nix
@@ -1,5 +1,9 @@
-{ mkDprintPlugin }:
+{ mkDprintRustPlugin }:
 
-mkDprintPlugin {
+mkDprintRustPlugin {
   pname = "g-plane-malva";
+  cargoBuildFlags = [
+    "-p"
+    "dprint_plugin_malva"
+  ];
 }
diff --git a/pkgs/by-name/dp/dprint/plugins/g-plane-markup_fmt.nix b/pkgs/by-name/dp/dprint/plugins/g-plane-markup_fmt.nix
index aa9fe3eb987d..d1795d9c3d31 100644
--- a/pkgs/by-name/dp/dprint/plugins/g-plane-markup_fmt.nix
+++ b/pkgs/by-name/dp/dprint/plugins/g-plane-markup_fmt.nix
@@ -1,5 +1,9 @@
-{ mkDprintPlugin }:
+{ mkDprintRustPlugin }:
 
-mkDprintPlugin {
+mkDprintRustPlugin {
   pname = "g-plane-markup_fmt";
+  cargoBuildFlags = [
+    "-p"
+    "dprint_plugin_markup"
+  ];
 }
diff --git a/pkgs/by-name/dp/dprint/plugins/g-plane-pretty_graphql.nix b/pkgs/by-name/dp/dprint/plugins/g-plane-pretty_graphql.nix
index 6b9ee726a1a5..dc7a913319fe 100644
--- a/pkgs/by-name/dp/dprint/plugins/g-plane-pretty_graphql.nix
+++ b/pkgs/by-name/dp/dprint/plugins/g-plane-pretty_graphql.nix
@@ -1,5 +1,9 @@
-{ mkDprintPlugin }:
+{ mkDprintRustPlugin }:
 
-mkDprintPlugin {
+mkDprintRustPlugin {
   pname = "g-plane-pretty_graphql";
+  cargoBuildFlags = [
+    "-p"
+    "dprint_plugin_graphql"
+  ];
 }
diff --git a/pkgs/by-name/dp/dprint/plugins/g-plane-pretty_yaml.nix b/pkgs/by-name/dp/dprint/plugins/g-plane-pretty_yaml.nix
index 26e27163e63c..2017ff598fdd 100644
--- a/pkgs/by-name/dp/dprint/plugins/g-plane-pretty_yaml.nix
+++ b/pkgs/by-name/dp/dprint/plugins/g-plane-pretty_yaml.nix
@@ -1,5 +1,9 @@
-{ mkDprintPlugin }:
+{ mkDprintRustPlugin }:
 
-mkDprintPlugin {
+mkDprintRustPlugin {
   pname = "g-plane-pretty_yaml";
+  cargoBuildFlags = [
+    "-p"
+    "dprint_plugin_yaml"
+  ];
 }
diff --git a/pkgs/by-name/dp/dprint/plugins/plugins.json b/pkgs/by-name/dp/dprint/plugins/plugins.json
index 3ea76731a86d..a404643f48ba 100644
--- a/pkgs/by-name/dp/dprint/plugins/plugins.json
+++ b/pkgs/by-name/dp/dprint/plugins/plugins.json
@@ -1,7 +1,8 @@
 {
   "dprint-plugin-biome": {
-    "description": "Biome (JS/TS/JSON) wrapper plugin",
-    "hash": "sha256-HX4IOjLOGiqacEPdoaGy6QWq7Va1SEOk0J7+U5Rz2QM=",
+    "cargoHash": "sha256-dhUcCpC0u6zpYVoBTQlD2iNUOgrPbnM6hZ9wovbzfno=",
+    "description": "Biome (JS/TS/JSON/CSS/GraphQL) wrapper plugin",
+    "hash": "sha256-j41acUtfslSGEFzlMj0/bkgQ8ZODaWfg4Y/Xb9XEd4E=",
     "initConfig": {
       "configExcludes": [
         "**/node_modules"
@@ -10,20 +11,26 @@
       "fileExtensions": [
         "ts",
         "tsx",
+        "mts",
+        "cts",
         "js",
         "jsx",
         "cjs",
         "mjs",
-        "json"
+        "json",
+        "jsonc"
       ]
     },
+    "owner": "dprint",
+    "repo": "dprint-plugin-biome",
+    "rev": "ced1c8e66668425d6f9ca9cd3cf67c181a44298b",
     "updateUrl": "https://plugins.dprint.dev/dprint/biome/latest.json",
-    "url": "https://plugins.dprint.dev/biome-0.13.0.wasm",
-    "version": "0.13.0"
+    "version": "0.16.2"
   },
   "dprint-plugin-dockerfile": {
+    "cargoHash": "sha256-ryeksOSp802dtyMPDI+C9E8N/HiFnVZAz64PH4DGIp0=",
     "description": "Dockerfile code formatter",
-    "hash": "sha256-GaK1sYdZPwQWJmz2ULcsGpWDiKjgPhqNRoGgQfGOkqc=",
+    "hash": "sha256-0sUB2x3i2l7pAFNAYQeJuyb2OlR5Cb2kl804p3VI80w=",
     "initConfig": {
       "configExcludes": [],
       "configKey": "dockerfile",
@@ -31,13 +38,16 @@
         "dockerfile"
       ]
     },
+    "owner": "dprint",
+    "repo": "dprint-plugin-dockerfile",
+    "rev": "c20fd3ee7851e1c0263c0b04322303ac24373e52",
     "updateUrl": "https://plugins.dprint.dev/dprint/dockerfile/latest.json",
-    "url": "https://plugins.dprint.dev/dockerfile-0.3.3.wasm",
     "version": "0.3.3"
   },
   "dprint-plugin-json": {
+    "cargoHash": "sha256-0RJVwNPCPvnG+txfjxwOdibi81CZtYAIWnpkpUp51/E=",
     "description": "JSON/JSONC code formatter",
-    "hash": "sha256-CetVbLXlgZcrBs6yxFNqkK4DK4TThL7qiDfJkYhFTN8=",
+    "hash": "sha256-a7/8P2s2Oe8aQkX1CmkRz6ZO3lFL6sY+y1A3JXjDJko=",
     "initConfig": {
       "configExcludes": [
         "**/*-lock.json"
@@ -47,13 +57,16 @@
         "json"
       ]
     },
+    "owner": "dprint",
+    "repo": "dprint-plugin-json",
+    "rev": "c0ad7d46a542cc2eed27e56d8ad63f8cc91beae0",
     "updateUrl": "https://plugins.dprint.dev/dprint/json/latest.json",
-    "url": "https://plugins.dprint.dev/json-0.21.1.wasm",
     "version": "0.21.1"
   },
   "dprint-plugin-jupyter": {
+    "cargoHash": "sha256-n8VvGMcz6c3y4XaGkHbrQj9a9GxGi4NamxRKs8bXydE=",
     "description": "Jupyter notebook code block formatter",
-    "hash": "sha256-7qM9MTTvvuPfx3WScO3jR0GEb8L0kHg24BJLsJYBiZg=",
+    "hash": "sha256-ha5gkQmjZlrtZbdiBEFgH0mDb/jwHY5eGKusXprmaNo=",
     "initConfig": {
       "configExcludes": [],
       "configKey": "jupyter",
@@ -61,13 +74,16 @@
         "ipynb"
       ]
     },
+    "owner": "dprint",
+    "repo": "dprint-plugin-jupyter",
+    "rev": "926316f1e9dbe6f821e59fdce495d66ba28874d4",
     "updateUrl": "https://plugins.dprint.dev/dprint/jupyter/latest.json",
-    "url": "https://plugins.dprint.dev/jupyter-0.2.1.wasm",
     "version": "0.2.1"
   },
   "dprint-plugin-mago": {
+    "cargoHash": "sha256-7ixDRZ+NCY+6F4qB+OmkmGvsVuGfDELKOMyow6XVImg=",
     "description": "Mago (PHP) wrapper plugin",
-    "hash": "sha256-QnQ82e+AGqVCJQiMqYOxGl9vDwnqTCu6aFRwOK39QTM=",
+    "hash": "sha256-l0eP78Z4IyBVvej73QN+tj8IKyH0KmQLWR+IHEm5Fr4=",
     "initConfig": {
       "configExcludes": [],
       "configKey": "mago",
@@ -75,13 +91,16 @@
         "php"
       ]
     },
+    "owner": "dprint",
+    "repo": "dprint-plugin-mago",
+    "rev": "d80b789b15285e9f560b27f09c0cacbbdc5790b9",
     "updateUrl": "https://plugins.dprint.dev/dprint/mago/latest.json",
-    "url": "https://plugins.dprint.dev/mago-0.0.1.wasm",
-    "version": "0.0.1"
+    "version": "0.47.0"
   },
   "dprint-plugin-markdown": {
+    "cargoHash": "sha256-DgwLx9bCw93mf6YENDFv68adHQmKOEFxp15MVyToa4o=",
     "description": "Markdown code formatter",
-    "hash": "sha256-XrTiMkgjHOD8a2N5Ips79+D2SbM36s9Hdk7o/iwGIlc=",
+    "hash": "sha256-L00RVpbt/PZWopWK9RGnzYQcsyNgqce2iCqmb2BVb1U=",
     "initConfig": {
       "configExcludes": [],
       "configKey": "markdown",
@@ -89,34 +108,61 @@
         "md"
       ]
     },
+    "owner": "dprint",
+    "repo": "dprint-plugin-markdown",
+    "rev": "77d5c8a47d06869dc78473d647e3450e1e2c82b6",
     "updateUrl": "https://plugins.dprint.dev/dprint/markdown/latest.json",
-    "url": "https://plugins.dprint.dev/markdown-0.20.0.wasm",
     "version": "0.20.0"
   },
   "dprint-plugin-oxc": {
-    "description": "Oxc (JS/TS) wrapper plugin",
-    "hash": "sha256-BctJI87x82s3gpCovPSbGp+PfdBuYRZnXeCWWyFHpRs=",
+    "cargoHash": "sha256-rU0wIt1TWNhxVjCPh/niHUSN5kPtkmDEUsUXkg2VuL0=",
+    "description": "Oxc (JS/TS/JSON/CSS/SCSS/Less/GraphQL/YAML/Markdown/TOML/HTML/Vue/Astro) wrapper plugin",
+    "hash": "sha256-fGlzbwvGRDm4UKgermljlAARiyp4aUEiUN8cvv1U3cw=",
     "initConfig": {
       "configExcludes": [
-        "**/node_modules"
+        "**/node_modules",
+        "**/*-lock.json"
       ],
       "configKey": "oxc",
       "fileExtensions": [
         "ts",
         "tsx",
+        "mts",
+        "cts",
         "js",
         "jsx",
         "cjs",
-        "mjs"
+        "mjs",
+        "json",
+        "jsonc",
+        "json5",
+        "css",
+        "scss",
+        "less",
+        "graphql",
+        "gql",
+        "graphqls",
+        "yaml",
+        "yml",
+        "md",
+        "markdown",
+        "toml",
+        "html",
+        "htm",
+        "vue",
+        "astro"
       ]
     },
+    "owner": "dprint",
+    "repo": "dprint-plugin-oxc",
+    "rev": "3d9b890e1fb5a41b1b1f094bf0358413a40be607",
     "updateUrl": "https://plugins.dprint.dev/dprint/oxc/latest.json",
-    "url": "https://plugins.dprint.dev/oxc-0.2.0.wasm",
-    "version": "0.2.0"
+    "version": "0.56.0"
   },
   "dprint-plugin-ruff": {
+    "cargoHash": "sha256-mTCBkmAuN0ENvseLpkxx+FEYrGGXF3fD3iFD2+1yroc=",
     "description": "Ruff (Python) wrapper plugin",
-    "hash": "sha256-kKdkIV4QbJZ8njBd8jVhwQsi7I3+PqWT/e3ORqWV7yQ=",
+    "hash": "sha256-97tNZb+Eds+NbnUIpZrQVq6vd0nth3GeqmlfdAmmJIg=",
     "initConfig": {
       "configExcludes": [],
       "configKey": "ruff",
@@ -125,13 +171,16 @@
         "pyi"
       ]
     },
+    "owner": "dprint",
+    "repo": "dprint-plugin-ruff",
+    "rev": "d5e2c7f3070dcd3c9eb726943e3c711bbd0ac4b5",
     "updateUrl": "https://plugins.dprint.dev/dprint/ruff/latest.json",
-    "url": "https://plugins.dprint.dev/ruff-0.6.12.wasm",
     "version": "0.6.12"
   },
   "dprint-plugin-toml": {
+    "cargoHash": "sha256-MTu4rWwp/TgBG/bs0vJ11R50xs/1QN4B9AiTElVuVm0=",
     "description": "TOML code formatter",
-    "hash": "sha256-ASbIESaRVC0wtSpjkHbsyD4Hus6HdjjO58aRX9Nrhik=",
+    "hash": "sha256-6QIehKchE8u6jbncClIGvufMUyiVI05mx+RzQak2fek=",
     "initConfig": {
       "configExcludes": [],
       "configKey": "toml",
@@ -139,13 +188,16 @@
         "toml"
       ]
     },
+    "owner": "dprint",
+    "repo": "dprint-plugin-toml",
+    "rev": "07383747e788015f7dbc224b7371b2bbe2f2cec5",
     "updateUrl": "https://plugins.dprint.dev/dprint/toml/latest.json",
-    "url": "https://plugins.dprint.dev/toml-0.7.0.wasm",
     "version": "0.7.0"
   },
   "dprint-plugin-typescript": {
+    "cargoHash": "sha256-A9D44Cl78WPgi/gTCs8sLIb4mW5cShwj9N3+u3ee1Qk=",
     "description": "TypeScript/JavaScript code formatter",
-    "hash": "sha256-01MkexYMHoHrBDkw3m+UCtzT1xNlEiHToChNTDDqQ8Q=",
+    "hash": "sha256-Z9YgLI51erj3jf6oyPKyJw6KmwQ/uKdt2o4cpJFAJac=",
     "initConfig": {
       "configExcludes": [
         "**/node_modules"
@@ -160,13 +212,16 @@
         "mjs"
       ]
     },
+    "owner": "dprint",
+    "repo": "dprint-plugin-typescript",
+    "rev": "2c759192bb0669c47bfec8ded2ccfd92b7681a1b",
     "updateUrl": "https://plugins.dprint.dev/dprint/typescript/latest.json",
-    "url": "https://plugins.dprint.dev/typescript-0.95.13.wasm",
     "version": "0.95.13"
   },
   "g-plane-malva": {
+    "cargoHash": "sha256-XO9JfGxG85Z9AFNujn5Z0fhQFauEUanjAdSwLP1flpw=",
     "description": "CSS, SCSS, Sass and Less formatter",
-    "hash": "sha256-6ioZNF6j8y0ObHbPdNrjz3eH+WMQdry4s624eTDLnX8=",
+    "hash": "sha256-ii2+2rwineIJNFAdKh93kNVy/p+DkVUVyGxHHg8EIno=",
     "initConfig": {
       "configExcludes": [
         "**/node_modules"
@@ -179,13 +234,16 @@
         "less"
       ]
     },
+    "owner": "g-plane",
+    "repo": "malva",
+    "rev": "85a47e9b7a3704460257fe00768433c4ebdb3494",
     "updateUrl": "https://plugins.dprint.dev/g-plane/malva/latest.json",
-    "url": "https://plugins.dprint.dev/g-plane/malva-v0.15.1.wasm",
     "version": "0.15.1"
   },
   "g-plane-markup_fmt": {
+    "cargoHash": "sha256-IdFeB7P8NuCsyc7B13ewJq1riwXxLGLs3WVTwOeUKzQ=",
     "description": "HTML, Vue, Svelte, Astro, Angular, Jinja, Twig, Nunjucks, and Vento formatter",
-    "hash": "sha256-bw7cMRYmqzWYqkp7RjT+HtL5jO6+GW9h/yOGQmw+bbU=",
+    "hash": "sha256-R2uMSX/e2C2oUFKyTZye4fomss+CcbxqxBpLPPVTxkE=",
     "initConfig": {
       "configExcludes": [],
       "configKey": "markup",
@@ -201,13 +259,16 @@
         "vto"
       ]
     },
+    "owner": "g-plane",
+    "repo": "markup_fmt",
+    "rev": "b47c64c50ace5b4d8aed67740af0394d2809b283",
     "updateUrl": "https://plugins.dprint.dev/g-plane/markup_fmt/latest.json",
-    "url": "https://plugins.dprint.dev/g-plane/markup_fmt-v0.25.3.wasm",
     "version": "0.25.3"
   },
   "g-plane-pretty_graphql": {
+    "cargoHash": "sha256-nhq0UM8Mk810Aof4sDFRy59r5zF4+kIW+SBj88s2+UU=",
     "description": "GraphQL formatter",
-    "hash": "sha256-xEEBnmxxiIPNOePBDS2HG6lfAhR4l53w+QDF2mXdyzg=",
+    "hash": "sha256-MruGPMEx3hJxonuNY+BpcPum22oBHIPtCMTNBpkr+o8=",
     "initConfig": {
       "configExcludes": [],
       "configKey": "graphql",
@@ -216,13 +277,16 @@
         "gql"
       ]
     },
+    "owner": "g-plane",
+    "repo": "pretty_graphql",
+    "rev": "da2086dc9a1aa08f18ac2db3e7bffc43c46cd24c",
     "updateUrl": "https://plugins.dprint.dev/g-plane/pretty_graphql/latest.json",
-    "url": "https://plugins.dprint.dev/g-plane/pretty_graphql-v0.2.3.wasm",
     "version": "0.2.3"
   },
   "g-plane-pretty_yaml": {
+    "cargoHash": "sha256-oT2Ci12eyF3Bf0bu9AwE5xNn81SLAD+NG8GPJ5UJKGQ=",
     "description": "YAML formatter",
-    "hash": "sha256-QKL92nBAMX6xsjUg86AHaaVXHu2wScTKkXXBue66Aa4=",
+    "hash": "sha256-Bbkw6a4Tjix0dDBWSdzZICuU7KUMM45XkVGG6yJ25ak=",
     "initConfig": {
       "configExcludes": [],
       "configKey": "yaml",
@@ -231,8 +295,10 @@
         "yml"
       ]
     },
+    "owner": "g-plane",
+    "repo": "pretty_yaml",
+    "rev": "8692d450e21b6dd8a573e561776e102cb5fdb171",
     "updateUrl": "https://plugins.dprint.dev/g-plane/pretty_yaml/latest.json",
-    "url": "https://plugins.dprint.dev/g-plane/pretty_yaml-v0.6.0.wasm",
     "version": "0.6.0"
   }
 }
diff --git a/pkgs/by-name/dp/dprint/plugins/update-plugins.py b/pkgs/by-name/dp/dprint/plugins/update-plugins.py
index 9c1e5c91883c..5ccf7dc320d6 100755
--- a/pkgs/by-name/dp/dprint/plugins/update-plugins.py
+++ b/pkgs/by-name/dp/dprint/plugins/update-plugins.py
@@ -1,151 +1,186 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i python3 -p nix 'python3.withPackages (ps: [ ps.requests ])'
+#!nix-shell -i python3 -p nix nix-prefetch-github 'python3.withPackages (ps: [ ps.requests ])'
 
+import fcntl
 import json
 import os
 from pathlib import Path
-import sys
+import re
 import subprocess
+import sys
 import requests
 
-USAGE = """Usage: {0} [ | plugin-name | plugin-file-path]
+USAGE = """Usage: {0} [ | plugin-name ]
 
 eg.
   {0}
-  {0} dprint-plugin-json
-  {0} /path/to/dprint-plugin-json.nix"""
+  {0} dprint-plugin-json"""
 
 FILE_PATH = Path(os.path.realpath(__file__))
-SCRIPT_DIR = FILE_PATH.parent
-
-pname = ""
-if len(sys.argv) > 1:
-    if "-help" in "".join(sys.argv):
-        print(USAGE.format(FILE_PATH.name))
-        exit(0)
-    pname = sys.argv[1]
-else:
-    pname = os.environ.get("UPDATE_NIX_PNAME", "")
+REPO_ROOT = FILE_PATH.parents[5]
+PLUGINS_JSON = FILE_PATH.parent / "plugins.json"
+INFO_URL = "https://plugins.dprint.dev/info.json"
+FAKE_HASH = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="
 
+pname = sys.argv[1] if len(sys.argv) > 1 else os.environ.get("UPDATE_NIX_PNAME", "")
 
-# get sri hash for a url, no unpack
-def nix_prefetch_url(url, algo="sha256"):
-    hash = (
-        subprocess.check_output(["nix-prefetch-url", "--type", algo, url])
-        .decode("utf-8")
-        .rstrip()
-    )
-    sri = (
-        subprocess.check_output(
-            # split by space is enough for this command
-            "nix --extra-experimental-features nix-command "
-            f"hash convert --hash-algo {algo} --to sri {hash}".split(" ")
-        )
-        .decode("utf-8")
-        .rstrip()
-    )
-    return sri
+if "-help" in sys.argv:
+    print(USAGE.format(FILE_PATH.name))
+    exit(0)
 
 
-# json object to nix string
-def json_to_nix(jsondata):
-    # to quote strings, dumps twice does it
-    json_str = json.dumps(json.dumps(jsondata))
-    return (
-        subprocess.check_output(
-            "nix --extra-experimental-features nix-command eval "
-            f"--expr 'builtins.fromJSON ''{json_str}''' --impure | nixfmt",
-            shell=True,
-        )
-        .decode("utf-8")
-        .rstrip()
-    )
+def load_plugins():
+    return json.loads(PLUGINS_JSON.read_text())
 
 
-# nix string to json object
-def nix_to_json(nixstr):
-    return json.loads(
-        subprocess.check_output(
-            f"nix --extra-experimental-features nix-command eval --json --expr '{nixstr}'",
-            shell=True,
-        )
-        .decode("utf-8")
-        .rstrip()
-    )
+def save_plugins(plugins):
+    PLUGINS_JSON.write_text(json.dumps(plugins, indent=2, sort_keys=True) + "\n")
 
 
-# nixfmt a file
-def nixfmt(nixfile):
-    subprocess.run(["nixfmt", nixfile])
+def match_pname(entry, plugins):
+    for candidate in (entry["name"], entry.get("displayName", "")):
+        matched = candidate.replace("/", "-")
+        if matched in plugins:
+            return matched
 
+    repo_url = entry.get("repoUrl", "").rstrip("/")
+    for matched, p in plugins.items():
+        if repo_url == f"https://github.com/{p.get('owner')}/{p.get('repo')}":
+            return matched
 
-def get_update_url(plugin_url):
-    """Get a single plugin's update url given the plugin's url"""
+    return None
 
-    # remove -version.wasm at the end
+
+def get_update_url(plugin_url):
     url = "-".join(plugin_url.split("-")[:-1])
     names = url.split("/")[3:]
-    # if single name then -> dprint/<name>
     if len(names) == 1:
         names.insert(0, "dprint")
     return "https://plugins.dprint.dev/" + "/".join(names) + "/latest.json"
 
 
-def write_plugin_derivation(drv_attrs):
-    drv = f"{{ mkDprintPlugin }}: mkDprintPlugin {json_to_nix(drv_attrs)}"
-    filepath = SCRIPT_DIR / f"{drv_attrs["pname"]}.nix"
-    with open(filepath, "w+", encoding="utf8") as f:
-        f.write(drv)
-    nixfmt(filepath)
+def get_hashes(owner, repo, version):
+    for rev in (version, f"v{version}"):
+        print(f"Prefetching {owner}/{repo} at {rev}")
+        try:
+            res = subprocess.check_output(
+                ["nix-prefetch-github", owner, repo, "--rev", rev],
+                stderr=subprocess.DEVNULL,
+            )
+            src_data = json.loads(res)
+            return src_data["rev"], src_data["hash"]
+        except subprocess.CalledProcessError:
+            continue
 
+    print(f"Failed to fetch {owner}/{repo} at {version} and v{version}")
+    return None, None
 
-def update_plugin_by_name(name):
-    """Update a single plugin by name"""
 
-    # allow passing in filename as well as pname
+def get_cargo_hash(pname, plugins):
+    print(f"Building {pname} to get cargoHash...")
+    plugins[pname]["cargoHash"] = FAKE_HASH
+    save_plugins(plugins)
+
+    try:
+        subprocess.check_output(
+            ["nix-build", "-A", f"dprint-plugins.{pname}.cargoDeps", "--no-out-link"],
+            cwd=REPO_ROOT,
+            stderr=subprocess.STDOUT,
+            text=True,
+        )
+        print(f"Wait, {pname} succeeded with fake hash?")
+        return FAKE_HASH
+    except subprocess.CalledProcessError as e:
+        m = re.search(r"got:\s+(sha256-[a-zA-Z0-9+/=]+)", e.output)
+        if m:
+            print(f"Found cargoHash for {pname}: {m.group(1)}")
+            return m.group(1)
+        print(f"Build failed for {pname} and no cargoHash found in output:\n{e.output}")
+        return None
+
+
+def update_plugin(plugins, pname, e):
+    if "repoUrl" not in e:
+        print(f"Skipping {pname} (no repoUrl, cannot build from source)")
+        return True
+
+    p = plugins.get(pname, {})
+    if p.get("version") == e["version"] and p.get("cargoHash"):
+        print(f"Skipping {pname} (already at {e['version']})")
+        return True
+
+    owner, repo = e["repoUrl"].rstrip("/").split("/")[-2:]
+
+    rev, src_hash = get_hashes(owner, repo, e["version"])
+    if not rev:
+        return False
+
+    prev = plugins.get(pname, {})
+    p = {
+        "owner": owner,
+        "repo": repo,
+        "rev": rev,
+        "hash": src_hash,
+        "version": e["version"],
+        "updateUrl": get_update_url(e["url"]),
+        "description": e["description"].rstrip("."),
+        "initConfig": {
+            "configKey": e.get("configKey", ""),
+            "configExcludes": e.get("configExcludes", []),
+            "fileExtensions": e.get("fileExtensions", []),
+        },
+    }
+    plugins[pname] = p
+
+    c_hash = get_cargo_hash(pname, plugins)
+    if c_hash:
+        p["cargoHash"] = c_hash
+        return True
+
+    if prev is None:
+        plugins.pop(pname, None)
+    else:
+        plugins[pname] = prev
+    print(f"WARNING: Could not fetch cargoHash for {pname}. Source build broken.")
+    return False
+
+
+def update_plugin_by_name(name):
     if name.endswith(".nix"):
         name = Path(name[:-4]).name
-    try:
-        p = (SCRIPT_DIR / f"{name}.nix").read_text().replace("\n", "")
-    except OSError as e:
-        print(f"failed to update plugin {name}: error: {e}")
-        exit(1)
 
-    start_idx = p.find("mkDprintPlugin {") + len("mkDprintPlugin {")
-    p = nix_to_json("{" + p[start_idx:].strip())
+    latest = requests.get(INFO_URL).json()["latest"]
+
+    with open(FILE_PATH, "r") as lock_file:
+        fcntl.flock(lock_file, fcntl.LOCK_EX)
+        plugins = load_plugins()
+        if name not in plugins:
+            print(f"plugin {name} not found in plugins.json")
+            exit(1)
 
-    data = requests.get(p["updateUrl"]).json()
-    p["url"] = data["url"]
-    p["version"] = data["version"]
-    p["hash"] = nix_prefetch_url(data["url"])
+        e = next(
+            (x for x in latest if match_pname(x, {name: plugins[name]}) == name), None
+        )
+        if e is None:
+            print(f"plugin {name} not found in dprint info.json")
+            exit(1)
 
-    write_plugin_derivation(p)
+        ok = update_plugin(plugins, name, e)
+        save_plugins(plugins)
+        if not ok:
+            exit(1)
 
 
 def update_plugins():
-    """Update all the plugins"""
-
-    data = requests.get("https://plugins.dprint.dev/info.json").json()["latest"]
-
-    for e in data:
-        update_url = get_update_url(e["url"])
-        pname = e["name"]
-        if "/" in e["name"]:
-            pname = pname.replace("/", "-")
-        drv_attrs = {
-            "url": e["url"],
-            "hash": nix_prefetch_url(e["url"]),
-            "updateUrl": update_url,
-            "pname": pname,
-            "version": e["version"],
-            "description": e["description"].rstrip("."),
-            "initConfig": {
-                "configKey": e["configKey"],
-                "configExcludes": e["configExcludes"],
-                "fileExtensions": e["fileExtensions"],
-            },
-        }
-        write_plugin_derivation(drv_attrs)
+    plugins = load_plugins()
+    latest = requests.get(INFO_URL).json()["latest"]
+
+    for e in latest:
+        matched = match_pname(e, plugins)
+        if matched:
+            update_plugin(plugins, matched, e)
+
+    save_plugins(plugins)
 
 
 if pname != "":
