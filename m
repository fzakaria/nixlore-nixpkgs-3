From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dprint-plugins: refactor plugins composition
Date: Mon, 21 Dec 2026 06:16:22 +0000
Message-ID: <605357.patch.367a76745c80@nixpkgs.nixlore.dev>
In-Reply-To: <605357@nixpkgs.nixlore.dev>
References: <605357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605357/commits/367a76745c80186275addc9795401fd20ffebf21
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit 3f9a7bd81799a5e00c1a5d78245540dfd81bb22a)
---
 pkgs/by-name/dp/dprint/plugins/default.nix    |  34 ++-
 .../dp/dprint/plugins/dprint-plugin-biome.nix |  19 +-
 .../plugins/dprint-plugin-dockerfile.nix      |  11 +-
 .../dp/dprint/plugins/dprint-plugin-json.nix  |  11 +-
 .../dprint/plugins/dprint-plugin-jupyter.nix  |  11 +-
 .../dp/dprint/plugins/dprint-plugin-mago.nix  |  11 +-
 .../dprint/plugins/dprint-plugin-markdown.nix |  11 +-
 .../dp/dprint/plugins/dprint-plugin-oxc.nix   |  18 +-
 .../dp/dprint/plugins/dprint-plugin-ruff.nix  |  14 +-
 .../dp/dprint/plugins/dprint-plugin-toml.nix  |  11 +-
 .../plugins/dprint-plugin-typescript.nix      |  18 +-
 .../dp/dprint/plugins/g-plane-malva.nix       |  16 +-
 .../dp/dprint/plugins/g-plane-markup_fmt.nix  |  21 +-
 .../dprint/plugins/g-plane-pretty_graphql.nix |  14 +-
 .../dp/dprint/plugins/g-plane-pretty_yaml.nix |  14 +-
 pkgs/by-name/dp/dprint/plugins/plugins.json   | 238 ++++++++++++++++++
 16 files changed, 284 insertions(+), 188 deletions(-)
 create mode 100644 pkgs/by-name/dp/dprint/plugins/plugins.json

diff --git a/pkgs/by-name/dp/dprint/plugins/default.nix b/pkgs/by-name/dp/dprint/plugins/default.nix
index 810d5d23481c..e57144a01794 100644
--- a/pkgs/by-name/dp/dprint/plugins/default.nix
+++ b/pkgs/by-name/dp/dprint/plugins/default.nix
@@ -4,8 +4,11 @@
   stdenv,
   dprint,
   writableTmpDirAsHomeHook,
+  callPackage,
 }:
 let
+  pluginsData = builtins.fromJSON (builtins.readFile ./plugins.json);
+
   mkDprintPlugin =
     {
       url,
@@ -56,20 +59,47 @@ let
         inherit initConfig updateUrl;
       };
     });
+
+  mkDprintPluginFromJson =
+    {
+      pname,
+      ...
+    }@args:
+    let
+      data = pluginsData.${pname} or (throw "Plugin ${pname} not found in plugins.json");
+      pos = builtins.unsafeGetAttrPos "pname" args;
+    in
+    (mkDprintPlugin {
+      inherit pname;
+      inherit (data)
+        url
+        hash
+        version
+        description
+        initConfig
+        updateUrl
+        ;
+    }).overrideAttrs
+      (_: { inherit pos; } // removeAttrs args [ "pname" ]);
+
   inherit (lib)
     filterAttrs
-    isDerivation
     mapAttrs'
     nameValuePair
     removeSuffix
     ;
+
   files = filterAttrs (
     name: type: type == "regular" && name != "default.nix" && lib.hasSuffix ".nix" name
   ) (builtins.readDir ./.);
+
   plugins = mapAttrs' (
     name: _:
-    nameValuePair (removeSuffix ".nix" name) (import (./. + "/${name}") { inherit mkDprintPlugin; })
+    nameValuePair (removeSuffix ".nix" name) (
+      callPackage (./. + "/${name}") { mkDprintPlugin = mkDprintPluginFromJson; }
+    )
   ) files;
+
   # Expects a function that receives the dprint plugin set as an input
   # and returns a list of plugins
   # Example:
diff --git a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-biome.nix b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-biome.nix
index 667d62e97ce6..15515f9ba5ad 100644
--- a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-biome.nix
+++ b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-biome.nix
@@ -1,22 +1,5 @@
 { mkDprintPlugin }:
+
 mkDprintPlugin {
-  description = "Biome (JS/TS/JSON) wrapper plugin";
-  hash = "sha256-HX4IOjLOGiqacEPdoaGy6QWq7Va1SEOk0J7+U5Rz2QM=";
-  initConfig = {
-    configExcludes = [ "**/node_modules" ];
-    configKey = "biome";
-    fileExtensions = [
-      "ts"
-      "tsx"
-      "js"
-      "jsx"
-      "cjs"
-      "mjs"
-      "json"
-    ];
-  };
   pname = "dprint-plugin-biome";
-  updateUrl = "https://plugins.dprint.dev/dprint/biome/latest.json";
-  url = "https://plugins.dprint.dev/biome-0.13.0.wasm";
-  version = "0.13.0";
 }
diff --git a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-dockerfile.nix b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-dockerfile.nix
index 1b6b85835d3e..b78dfb32bb9e 100644
--- a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-dockerfile.nix
+++ b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-dockerfile.nix
@@ -1,14 +1,5 @@
 { mkDprintPlugin }:
+
 mkDprintPlugin {
-  description = "Dockerfile code formatter";
-  hash = "sha256-GaK1sYdZPwQWJmz2ULcsGpWDiKjgPhqNRoGgQfGOkqc=";
-  initConfig = {
-    configExcludes = [ ];
-    configKey = "dockerfile";
-    fileExtensions = [ "dockerfile" ];
-  };
   pname = "dprint-plugin-dockerfile";
-  updateUrl = "https://plugins.dprint.dev/dprint/dockerfile/latest.json";
-  url = "https://plugins.dprint.dev/dockerfile-0.3.3.wasm";
-  version = "0.3.3";
 }
diff --git a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-json.nix b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-json.nix
index 2060b3d9fd81..8016b44467bd 100644
--- a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-json.nix
+++ b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-json.nix
@@ -1,14 +1,5 @@
 { mkDprintPlugin }:
+
 mkDprintPlugin {
-  description = "JSON/JSONC code formatter";
-  hash = "sha256-CetVbLXlgZcrBs6yxFNqkK4DK4TThL7qiDfJkYhFTN8=";
-  initConfig = {
-    configExcludes = [ "**/*-lock.json" ];
-    configKey = "json";
-    fileExtensions = [ "json" ];
-  };
   pname = "dprint-plugin-json";
-  updateUrl = "https://plugins.dprint.dev/dprint/json/latest.json";
-  url = "https://plugins.dprint.dev/json-0.21.1.wasm";
-  version = "0.21.1";
 }
diff --git a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-jupyter.nix b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-jupyter.nix
index cf6756614afc..9bad9670e445 100644
--- a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-jupyter.nix
+++ b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-jupyter.nix
@@ -1,14 +1,5 @@
 { mkDprintPlugin }:
+
 mkDprintPlugin {
-  description = "Jupyter notebook code block formatter";
-  hash = "sha256-7qM9MTTvvuPfx3WScO3jR0GEb8L0kHg24BJLsJYBiZg=";
-  initConfig = {
-    configExcludes = [ ];
-    configKey = "jupyter";
-    fileExtensions = [ "ipynb" ];
-  };
   pname = "dprint-plugin-jupyter";
-  updateUrl = "https://plugins.dprint.dev/dprint/jupyter/latest.json";
-  url = "https://plugins.dprint.dev/jupyter-0.2.1.wasm";
-  version = "0.2.1";
 }
diff --git a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-mago.nix b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-mago.nix
index 4618fe01e116..a968faaa03a5 100644
--- a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-mago.nix
+++ b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-mago.nix
@@ -1,14 +1,5 @@
 { mkDprintPlugin }:
+
 mkDprintPlugin {
-  description = "Mago (PHP) wrapper plugin";
-  hash = "sha256-QnQ82e+AGqVCJQiMqYOxGl9vDwnqTCu6aFRwOK39QTM=";
-  initConfig = {
-    configExcludes = [ ];
-    configKey = "mago";
-    fileExtensions = [ "php" ];
-  };
   pname = "dprint-plugin-mago";
-  updateUrl = "https://plugins.dprint.dev/dprint/mago/latest.json";
-  url = "https://plugins.dprint.dev/mago-0.0.1.wasm";
-  version = "0.0.1";
 }
diff --git a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-markdown.nix b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-markdown.nix
index 6cacf56dd4bf..49f3aaba2191 100644
--- a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-markdown.nix
+++ b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-markdown.nix
@@ -1,14 +1,5 @@
 { mkDprintPlugin }:
+
 mkDprintPlugin {
-  description = "Markdown code formatter";
-  hash = "sha256-XrTiMkgjHOD8a2N5Ips79+D2SbM36s9Hdk7o/iwGIlc=";
-  initConfig = {
-    configExcludes = [ ];
-    configKey = "markdown";
-    fileExtensions = [ "md" ];
-  };
   pname = "dprint-plugin-markdown";
-  updateUrl = "https://plugins.dprint.dev/dprint/markdown/latest.json";
-  url = "https://plugins.dprint.dev/markdown-0.20.0.wasm";
-  version = "0.20.0";
 }
diff --git a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-oxc.nix b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-oxc.nix
index 847cd6fc487c..a11d6d97f48f 100644
--- a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-oxc.nix
+++ b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-oxc.nix
@@ -1,21 +1,5 @@
 { mkDprintPlugin }:
+
 mkDprintPlugin {
-  description = "Oxc (JS/TS) wrapper plugin";
-  hash = "sha256-BctJI87x82s3gpCovPSbGp+PfdBuYRZnXeCWWyFHpRs=";
-  initConfig = {
-    configExcludes = [ "**/node_modules" ];
-    configKey = "oxc";
-    fileExtensions = [
-      "ts"
-      "tsx"
-      "js"
-      "jsx"
-      "cjs"
-      "mjs"
-    ];
-  };
   pname = "dprint-plugin-oxc";
-  updateUrl = "https://plugins.dprint.dev/dprint/oxc/latest.json";
-  url = "https://plugins.dprint.dev/oxc-0.2.0.wasm";
-  version = "0.2.0";
 }
diff --git a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-ruff.nix b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-ruff.nix
index 03aa8313ac7e..51be44f3d651 100644
--- a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-ruff.nix
+++ b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-ruff.nix
@@ -1,17 +1,5 @@
 { mkDprintPlugin }:
+
 mkDprintPlugin {
-  description = "Ruff (Python) wrapper plugin";
-  hash = "sha256-kKdkIV4QbJZ8njBd8jVhwQsi7I3+PqWT/e3ORqWV7yQ=";
-  initConfig = {
-    configExcludes = [ ];
-    configKey = "ruff";
-    fileExtensions = [
-      "py"
-      "pyi"
-    ];
-  };
   pname = "dprint-plugin-ruff";
-  updateUrl = "https://plugins.dprint.dev/dprint/ruff/latest.json";
-  url = "https://plugins.dprint.dev/ruff-0.6.12.wasm";
-  version = "0.6.12";
 }
diff --git a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-toml.nix b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-toml.nix
index 0deb3474cc9b..a62985a1150b 100644
--- a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-toml.nix
+++ b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-toml.nix
@@ -1,14 +1,5 @@
 { mkDprintPlugin }:
+
 mkDprintPlugin {
-  description = "TOML code formatter";
-  hash = "sha256-ASbIESaRVC0wtSpjkHbsyD4Hus6HdjjO58aRX9Nrhik=";
-  initConfig = {
-    configExcludes = [ ];
-    configKey = "toml";
-    fileExtensions = [ "toml" ];
-  };
   pname = "dprint-plugin-toml";
-  updateUrl = "https://plugins.dprint.dev/dprint/toml/latest.json";
-  url = "https://plugins.dprint.dev/toml-0.7.0.wasm";
-  version = "0.7.0";
 }
diff --git a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-typescript.nix b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-typescript.nix
index 1ab775795936..da133d42f792 100644
--- a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-typescript.nix
+++ b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-typescript.nix
@@ -1,21 +1,5 @@
 { mkDprintPlugin }:
+
 mkDprintPlugin {
-  description = "TypeScript/JavaScript code formatter";
-  hash = "sha256-01MkexYMHoHrBDkw3m+UCtzT1xNlEiHToChNTDDqQ8Q=";
-  initConfig = {
-    configExcludes = [ "**/node_modules" ];
-    configKey = "typescript";
-    fileExtensions = [
-      "ts"
-      "tsx"
-      "js"
-      "jsx"
-      "cjs"
-      "mjs"
-    ];
-  };
   pname = "dprint-plugin-typescript";
-  updateUrl = "https://plugins.dprint.dev/dprint/typescript/latest.json";
-  url = "https://plugins.dprint.dev/typescript-0.95.13.wasm";
-  version = "0.95.13";
 }
diff --git a/pkgs/by-name/dp/dprint/plugins/g-plane-malva.nix b/pkgs/by-name/dp/dprint/plugins/g-plane-malva.nix
index e884633d88aa..1b461b860fa5 100644
--- a/pkgs/by-name/dp/dprint/plugins/g-plane-malva.nix
+++ b/pkgs/by-name/dp/dprint/plugins/g-plane-malva.nix
@@ -1,19 +1,5 @@
 { mkDprintPlugin }:
+
 mkDprintPlugin {
-  description = "CSS, SCSS, Sass and Less formatter";
-  hash = "sha256-6ioZNF6j8y0ObHbPdNrjz3eH+WMQdry4s624eTDLnX8=";
-  initConfig = {
-    configExcludes = [ "**/node_modules" ];
-    configKey = "malva";
-    fileExtensions = [
-      "css"
-      "scss"
-      "sass"
-      "less"
-    ];
-  };
   pname = "g-plane-malva";
-  updateUrl = "https://plugins.dprint.dev/g-plane/malva/latest.json";
-  url = "https://plugins.dprint.dev/g-plane/malva-v0.15.1.wasm";
-  version = "0.15.1";
 }
diff --git a/pkgs/by-name/dp/dprint/plugins/g-plane-markup_fmt.nix b/pkgs/by-name/dp/dprint/plugins/g-plane-markup_fmt.nix
index 79aa406a1423..aa9fe3eb987d 100644
--- a/pkgs/by-name/dp/dprint/plugins/g-plane-markup_fmt.nix
+++ b/pkgs/by-name/dp/dprint/plugins/g-plane-markup_fmt.nix
@@ -1,24 +1,5 @@
 { mkDprintPlugin }:
+
 mkDprintPlugin {
-  description = "HTML, Vue, Svelte, Astro, Angular, Jinja, Twig, Nunjucks, and Vento formatter";
-  hash = "sha256-bw7cMRYmqzWYqkp7RjT+HtL5jO6+GW9h/yOGQmw+bbU=";
-  initConfig = {
-    configExcludes = [ ];
-    configKey = "markup";
-    fileExtensions = [
-      "html"
-      "vue"
-      "svelte"
-      "astro"
-      "jinja"
-      "jinja2"
-      "twig"
-      "njk"
-      "vto"
-    ];
-  };
   pname = "g-plane-markup_fmt";
-  updateUrl = "https://plugins.dprint.dev/g-plane/markup_fmt/latest.json";
-  url = "https://plugins.dprint.dev/g-plane/markup_fmt-v0.25.3.wasm";
-  version = "0.25.3";
 }
diff --git a/pkgs/by-name/dp/dprint/plugins/g-plane-pretty_graphql.nix b/pkgs/by-name/dp/dprint/plugins/g-plane-pretty_graphql.nix
index 084bdadbb763..6b9ee726a1a5 100644
--- a/pkgs/by-name/dp/dprint/plugins/g-plane-pretty_graphql.nix
+++ b/pkgs/by-name/dp/dprint/plugins/g-plane-pretty_graphql.nix
@@ -1,17 +1,5 @@
 { mkDprintPlugin }:
+
 mkDprintPlugin {
-  description = "GraphQL formatter";
-  hash = "sha256-xEEBnmxxiIPNOePBDS2HG6lfAhR4l53w+QDF2mXdyzg=";
-  initConfig = {
-    configExcludes = [ ];
-    configKey = "graphql";
-    fileExtensions = [
-      "graphql"
-      "gql"
-    ];
-  };
   pname = "g-plane-pretty_graphql";
-  updateUrl = "https://plugins.dprint.dev/g-plane/pretty_graphql/latest.json";
-  url = "https://plugins.dprint.dev/g-plane/pretty_graphql-v0.2.3.wasm";
-  version = "0.2.3";
 }
diff --git a/pkgs/by-name/dp/dprint/plugins/g-plane-pretty_yaml.nix b/pkgs/by-name/dp/dprint/plugins/g-plane-pretty_yaml.nix
index 3e48919f84fe..26e27163e63c 100644
--- a/pkgs/by-name/dp/dprint/plugins/g-plane-pretty_yaml.nix
+++ b/pkgs/by-name/dp/dprint/plugins/g-plane-pretty_yaml.nix
@@ -1,17 +1,5 @@
 { mkDprintPlugin }:
+
 mkDprintPlugin {
-  description = "YAML formatter";
-  hash = "sha256-QKL92nBAMX6xsjUg86AHaaVXHu2wScTKkXXBue66Aa4=";
-  initConfig = {
-    configExcludes = [ ];
-    configKey = "yaml";
-    fileExtensions = [
-      "yaml"
-      "yml"
-    ];
-  };
   pname = "g-plane-pretty_yaml";
-  updateUrl = "https://plugins.dprint.dev/g-plane/pretty_yaml/latest.json";
-  url = "https://plugins.dprint.dev/g-plane/pretty_yaml-v0.6.0.wasm";
-  version = "0.6.0";
 }
diff --git a/pkgs/by-name/dp/dprint/plugins/plugins.json b/pkgs/by-name/dp/dprint/plugins/plugins.json
new file mode 100644
index 000000000000..3ea76731a86d
--- /dev/null
+++ b/pkgs/by-name/dp/dprint/plugins/plugins.json
@@ -0,0 +1,238 @@
+{
+  "dprint-plugin-biome": {
+    "description": "Biome (JS/TS/JSON) wrapper plugin",
+    "hash": "sha256-HX4IOjLOGiqacEPdoaGy6QWq7Va1SEOk0J7+U5Rz2QM=",
+    "initConfig": {
+      "configExcludes": [
+        "**/node_modules"
+      ],
+      "configKey": "biome",
+      "fileExtensions": [
+        "ts",
+        "tsx",
+        "js",
+        "jsx",
+        "cjs",
+        "mjs",
+        "json"
+      ]
+    },
+    "updateUrl": "https://plugins.dprint.dev/dprint/biome/latest.json",
+    "url": "https://plugins.dprint.dev/biome-0.13.0.wasm",
+    "version": "0.13.0"
+  },
+  "dprint-plugin-dockerfile": {
+    "description": "Dockerfile code formatter",
+    "hash": "sha256-GaK1sYdZPwQWJmz2ULcsGpWDiKjgPhqNRoGgQfGOkqc=",
+    "initConfig": {
+      "configExcludes": [],
+      "configKey": "dockerfile",
+      "fileExtensions": [
+        "dockerfile"
+      ]
+    },
+    "updateUrl": "https://plugins.dprint.dev/dprint/dockerfile/latest.json",
+    "url": "https://plugins.dprint.dev/dockerfile-0.3.3.wasm",
+    "version": "0.3.3"
+  },
+  "dprint-plugin-json": {
+    "description": "JSON/JSONC code formatter",
+    "hash": "sha256-CetVbLXlgZcrBs6yxFNqkK4DK4TThL7qiDfJkYhFTN8=",
+    "initConfig": {
+      "configExcludes": [
+        "**/*-lock.json"
+      ],
+      "configKey": "json",
+      "fileExtensions": [
+        "json"
+      ]
+    },
+    "updateUrl": "https://plugins.dprint.dev/dprint/json/latest.json",
+    "url": "https://plugins.dprint.dev/json-0.21.1.wasm",
+    "version": "0.21.1"
+  },
+  "dprint-plugin-jupyter": {
+    "description": "Jupyter notebook code block formatter",
+    "hash": "sha256-7qM9MTTvvuPfx3WScO3jR0GEb8L0kHg24BJLsJYBiZg=",
+    "initConfig": {
+      "configExcludes": [],
+      "configKey": "jupyter",
+      "fileExtensions": [
+        "ipynb"
+      ]
+    },
+    "updateUrl": "https://plugins.dprint.dev/dprint/jupyter/latest.json",
+    "url": "https://plugins.dprint.dev/jupyter-0.2.1.wasm",
+    "version": "0.2.1"
+  },
+  "dprint-plugin-mago": {
+    "description": "Mago (PHP) wrapper plugin",
+    "hash": "sha256-QnQ82e+AGqVCJQiMqYOxGl9vDwnqTCu6aFRwOK39QTM=",
+    "initConfig": {
+      "configExcludes": [],
+      "configKey": "mago",
+      "fileExtensions": [
+        "php"
+      ]
+    },
+    "updateUrl": "https://plugins.dprint.dev/dprint/mago/latest.json",
+    "url": "https://plugins.dprint.dev/mago-0.0.1.wasm",
+    "version": "0.0.1"
+  },
+  "dprint-plugin-markdown": {
+    "description": "Markdown code formatter",
+    "hash": "sha256-XrTiMkgjHOD8a2N5Ips79+D2SbM36s9Hdk7o/iwGIlc=",
+    "initConfig": {
+      "configExcludes": [],
+      "configKey": "markdown",
+      "fileExtensions": [
+        "md"
+      ]
+    },
+    "updateUrl": "https://plugins.dprint.dev/dprint/markdown/latest.json",
+    "url": "https://plugins.dprint.dev/markdown-0.20.0.wasm",
+    "version": "0.20.0"
+  },
+  "dprint-plugin-oxc": {
+    "description": "Oxc (JS/TS) wrapper plugin",
+    "hash": "sha256-BctJI87x82s3gpCovPSbGp+PfdBuYRZnXeCWWyFHpRs=",
+    "initConfig": {
+      "configExcludes": [
+        "**/node_modules"
+      ],
+      "configKey": "oxc",
+      "fileExtensions": [
+        "ts",
+        "tsx",
+        "js",
+        "jsx",
+        "cjs",
+        "mjs"
+      ]
+    },
+    "updateUrl": "https://plugins.dprint.dev/dprint/oxc/latest.json",
+    "url": "https://plugins.dprint.dev/oxc-0.2.0.wasm",
+    "version": "0.2.0"
+  },
+  "dprint-plugin-ruff": {
+    "description": "Ruff (Python) wrapper plugin",
+    "hash": "sha256-kKdkIV4QbJZ8njBd8jVhwQsi7I3+PqWT/e3ORqWV7yQ=",
+    "initConfig": {
+      "configExcludes": [],
+      "configKey": "ruff",
+      "fileExtensions": [
+        "py",
+        "pyi"
+      ]
+    },
+    "updateUrl": "https://plugins.dprint.dev/dprint/ruff/latest.json",
+    "url": "https://plugins.dprint.dev/ruff-0.6.12.wasm",
+    "version": "0.6.12"
+  },
+  "dprint-plugin-toml": {
+    "description": "TOML code formatter",
+    "hash": "sha256-ASbIESaRVC0wtSpjkHbsyD4Hus6HdjjO58aRX9Nrhik=",
+    "initConfig": {
+      "configExcludes": [],
+      "configKey": "toml",
+      "fileExtensions": [
+        "toml"
+      ]
+    },
+    "updateUrl": "https://plugins.dprint.dev/dprint/toml/latest.json",
+    "url": "https://plugins.dprint.dev/toml-0.7.0.wasm",
+    "version": "0.7.0"
+  },
+  "dprint-plugin-typescript": {
+    "description": "TypeScript/JavaScript code formatter",
+    "hash": "sha256-01MkexYMHoHrBDkw3m+UCtzT1xNlEiHToChNTDDqQ8Q=",
+    "initConfig": {
+      "configExcludes": [
+        "**/node_modules"
+      ],
+      "configKey": "typescript",
+      "fileExtensions": [
+        "ts",
+        "tsx",
+        "js",
+        "jsx",
+        "cjs",
+        "mjs"
+      ]
+    },
+    "updateUrl": "https://plugins.dprint.dev/dprint/typescript/latest.json",
+    "url": "https://plugins.dprint.dev/typescript-0.95.13.wasm",
+    "version": "0.95.13"
+  },
+  "g-plane-malva": {
+    "description": "CSS, SCSS, Sass and Less formatter",
+    "hash": "sha256-6ioZNF6j8y0ObHbPdNrjz3eH+WMQdry4s624eTDLnX8=",
+    "initConfig": {
+      "configExcludes": [
+        "**/node_modules"
+      ],
+      "configKey": "malva",
+      "fileExtensions": [
+        "css",
+        "scss",
+        "sass",
+        "less"
+      ]
+    },
+    "updateUrl": "https://plugins.dprint.dev/g-plane/malva/latest.json",
+    "url": "https://plugins.dprint.dev/g-plane/malva-v0.15.1.wasm",
+    "version": "0.15.1"
+  },
+  "g-plane-markup_fmt": {
+    "description": "HTML, Vue, Svelte, Astro, Angular, Jinja, Twig, Nunjucks, and Vento formatter",
+    "hash": "sha256-bw7cMRYmqzWYqkp7RjT+HtL5jO6+GW9h/yOGQmw+bbU=",
+    "initConfig": {
+      "configExcludes": [],
+      "configKey": "markup",
+      "fileExtensions": [
+        "html",
+        "vue",
+        "svelte",
+        "astro",
+        "jinja",
+        "jinja2",
+        "twig",
+        "njk",
+        "vto"
+      ]
+    },
+    "updateUrl": "https://plugins.dprint.dev/g-plane/markup_fmt/latest.json",
+    "url": "https://plugins.dprint.dev/g-plane/markup_fmt-v0.25.3.wasm",
+    "version": "0.25.3"
+  },
+  "g-plane-pretty_graphql": {
+    "description": "GraphQL formatter",
+    "hash": "sha256-xEEBnmxxiIPNOePBDS2HG6lfAhR4l53w+QDF2mXdyzg=",
+    "initConfig": {
+      "configExcludes": [],
+      "configKey": "graphql",
+      "fileExtensions": [
+        "graphql",
+        "gql"
+      ]
+    },
+    "updateUrl": "https://plugins.dprint.dev/g-plane/pretty_graphql/latest.json",
+    "url": "https://plugins.dprint.dev/g-plane/pretty_graphql-v0.2.3.wasm",
+    "version": "0.2.3"
+  },
+  "g-plane-pretty_yaml": {
+    "description": "YAML formatter",
+    "hash": "sha256-QKL92nBAMX6xsjUg86AHaaVXHu2wScTKkXXBue66Aa4=",
+    "initConfig": {
+      "configExcludes": [],
+      "configKey": "yaml",
+      "fileExtensions": [
+        "yaml",
+        "yml"
+      ]
+    },
+    "updateUrl": "https://plugins.dprint.dev/g-plane/pretty_yaml/latest.json",
+    "url": "https://plugins.dprint.dev/g-plane/pretty_yaml-v0.6.0.wasm",
+    "version": "0.6.0"
+  }
+}
