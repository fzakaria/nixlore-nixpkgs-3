From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dprint-plugins: update plugins
Date: Sun, 20 Dec 2026 06:35:14 +0000
Message-ID: <604954.patch.4927652e69e6@nixpkgs.nixlore.dev>
In-Reply-To: <604954@nixpkgs.nixlore.dev>
References: <604954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604954/commits/4927652e69e663db6703c2382f384bc924ca6152
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates:
- dprint-plugin-biome: 0.13.0 -> 0.16.2
- dprint-plugin-dockerfile: 0.3.3 -> 0.11.0
- dprint-plugin-json: 0.21.1 -> 0.28.3
- dprint-plugin-jupyter: 0.2.1 -> 0.6.4
- dprint-plugin-mago: 0.0.1 -> 0.47.0
- dprint-plugin-markdown: 0.20.0 -> 0.31.1
- dprint-plugin-oxc: 0.2.0 -> 0.56.0
- dprint-plugin-ruff: 0.6.12 -> 0.12.8
- dprint-plugin-toml: 0.7.0 -> 0.11.3
- dprint-plugin-typescript: 0.95.13 -> 0.104.2
- g-plane-malva: 0.15.1 -> 0.16.2
- g-plane-markup_fmt: 0.25.3 -> 0.28.0

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../dp/dprint/plugins/dprint-plugin-mago.nix  |   3 +-
 .../dp/dprint/plugins/g-plane-markup_fmt.nix  |   2 +-
 pkgs/by-name/dp/dprint/plugins/plugins.json   | 183 +++++++++++-------
 3 files changed, 111 insertions(+), 77 deletions(-)

diff --git a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-mago.nix b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-mago.nix
index 1da6a11ab282..a93bf0247a96 100644
--- a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-mago.nix
+++ b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-mago.nix
@@ -1,7 +1,8 @@
-{ mkDprintRustPlugin }:
+{ mkDprintRustPlugin, rustPackages_1_100 }:
 
 mkDprintRustPlugin {
   pname = "dprint-plugin-mago";
+  rustPlatform = rustPackages_1_100.rustPlatform;
   cargoBuildFlags = [
     "--features"
     "wasm"
diff --git a/pkgs/by-name/dp/dprint/plugins/g-plane-markup_fmt.nix b/pkgs/by-name/dp/dprint/plugins/g-plane-markup_fmt.nix
index c8d093aba5f7..d1795d9c3d31 100644
--- a/pkgs/by-name/dp/dprint/plugins/g-plane-markup_fmt.nix
+++ b/pkgs/by-name/dp/dprint/plugins/g-plane-markup_fmt.nix
@@ -4,6 +4,6 @@ mkDprintRustPlugin {
   pname = "g-plane-markup_fmt";
   cargoBuildFlags = [
     "-p"
-    "dprint_plugin_markup_fmt"
+    "dprint_plugin_markup"
   ];
 }
diff --git a/pkgs/by-name/dp/dprint/plugins/plugins.json b/pkgs/by-name/dp/dprint/plugins/plugins.json
index 9d07763c0883..a91d1909696f 100644
--- a/pkgs/by-name/dp/dprint/plugins/plugins.json
+++ b/pkgs/by-name/dp/dprint/plugins/plugins.json
@@ -1,8 +1,8 @@
 {
   "dprint-plugin-biome": {
-    "cargoHash": "",
-    "description": "Biome (JS/TS/JSON) wrapper plugin",
-    "hash": "sha256-6JaQd89gK1dx3ixltIaPr6JSNOge5anpA7Z5Xhg1IOY=",
+    "cargoHash": "sha256-dhUcCpC0u6zpYVoBTQlD2iNUOgrPbnM6hZ9wovbzfno=",
+    "description": "Biome (JS/TS/JSON/CSS/GraphQL) wrapper plugin",
+    "hash": "sha256-j41acUtfslSGEFzlMj0/bkgQ8ZODaWfg4Y/Xb9XEd4E=",
     "initConfig": {
       "configExcludes": [
         "**/node_modules"
@@ -11,62 +11,67 @@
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
     "owner": "dprint",
     "repo": "dprint-plugin-biome",
-    "rev": "04231e1a65dc6036f3d23738bd7b51d8e2142476",
+    "rev": "ced1c8e66668425d6f9ca9cd3cf67c181a44298b",
     "updateUrl": "https://plugins.dprint.dev/dprint/biome/latest.json",
-    "url": "https://plugins.dprint.dev/biome-0.13.0.wasm",
-    "version": "0.13.0"
+    "version": "0.16.2"
   },
   "dprint-plugin-dockerfile": {
-    "cargoHash": "",
+    "cargoHash": "sha256-LsSHfOM/YC0+Q/ht0GCgJ1ho9YQhEc80DTm/eJqY+A4=",
     "description": "Dockerfile code formatter",
-    "hash": "sha256-0sUB2x3i2l7pAFNAYQeJuyb2OlR5Cb2kl804p3VI80w=",
+    "hash": "sha256-ehV1ydiPVWLn6qPQd4H7v5P6KCXzv2SSwu6mvaJA6lk=",
     "initConfig": {
       "configExcludes": [],
       "configKey": "dockerfile",
       "fileExtensions": [
-        "dockerfile"
+        "dockerfile",
+        "Dockerfile",
+        "containerfile",
+        "Containerfile"
       ]
     },
     "owner": "dprint",
     "repo": "dprint-plugin-dockerfile",
-    "rev": "c20fd3ee7851e1c0263c0b04322303ac24373e52",
+    "rev": "4ba7fcfb63f5ed87f5ca18cd94e5d8fff2c05962",
     "updateUrl": "https://plugins.dprint.dev/dprint/dockerfile/latest.json",
-    "url": "https://plugins.dprint.dev/dockerfile-0.3.3.wasm",
-    "version": "0.3.3"
+    "version": "0.11.0"
   },
   "dprint-plugin-json": {
-    "cargoHash": "",
-    "description": "JSON/JSONC code formatter",
-    "hash": "sha256-a7/8P2s2Oe8aQkX1CmkRz6ZO3lFL6sY+y1A3JXjDJko=",
+    "cargoHash": "sha256-zuLG2E4uJsukKAA0+CzNyw1it3pdCAwwmshwGKfmSSk=",
+    "description": "JSON/JSONC/JSON5 code formatter",
+    "hash": "sha256-LVmU8arTVyrLXL+sg/xXFvICeSQcy984oataEpjyM9Y=",
     "initConfig": {
       "configExcludes": [
         "**/*-lock.json"
       ],
       "configKey": "json",
       "fileExtensions": [
-        "json"
+        "json",
+        "jsonc",
+        "json5"
       ]
     },
     "owner": "dprint",
     "repo": "dprint-plugin-json",
-    "rev": "c0ad7d46a542cc2eed27e56d8ad63f8cc91beae0",
+    "rev": "0aa963ff90521f779366a644efd143e63178804a",
     "updateUrl": "https://plugins.dprint.dev/dprint/json/latest.json",
-    "url": "https://plugins.dprint.dev/json-0.21.1.wasm",
-    "version": "0.21.1"
+    "version": "0.28.3"
   },
   "dprint-plugin-jupyter": {
-    "cargoHash": "",
+    "cargoHash": "sha256-ORY7sBY4U28s7oVG1PNOjOXqGxtP2etopJu304bq62M=",
     "description": "Jupyter notebook code block formatter",
-    "hash": "sha256-ha5gkQmjZlrtZbdiBEFgH0mDb/jwHY5eGKusXprmaNo=",
+    "hash": "sha256-iUeL47CL0tLXrN6G6s+QdIGx27mIQozBv+PHDJkqca4=",
     "initConfig": {
       "configExcludes": [],
       "configKey": "jupyter",
@@ -76,15 +81,14 @@
     },
     "owner": "dprint",
     "repo": "dprint-plugin-jupyter",
-    "rev": "926316f1e9dbe6f821e59fdce495d66ba28874d4",
+    "rev": "52cdd40fc30897799fc4734b2d05fccbc8c136cc",
     "updateUrl": "https://plugins.dprint.dev/dprint/jupyter/latest.json",
-    "url": "https://plugins.dprint.dev/jupyter-0.2.1.wasm",
-    "version": "0.2.1"
+    "version": "0.6.4"
   },
   "dprint-plugin-mago": {
-    "cargoHash": "",
+    "cargoHash": "sha256-7ixDRZ+NCY+6F4qB+OmkmGvsVuGfDELKOMyow6XVImg=",
     "description": "Mago (PHP) wrapper plugin",
-    "hash": "sha256-1E7H+Pl2a4bsHuNWuBVM5dRAZYYzj0GA4W+bEH/mOJ4=",
+    "hash": "sha256-l0eP78Z4IyBVvej73QN+tj8IKyH0KmQLWR+IHEm5Fr4=",
     "initConfig": {
       "configExcludes": [],
       "configKey": "mago",
@@ -94,58 +98,81 @@
     },
     "owner": "dprint",
     "repo": "dprint-plugin-mago",
-    "rev": "1846153a1344b787e2329f47e1c41a40eb28f6a2",
+    "rev": "d80b789b15285e9f560b27f09c0cacbbdc5790b9",
     "updateUrl": "https://plugins.dprint.dev/dprint/mago/latest.json",
-    "url": "https://plugins.dprint.dev/mago-0.0.1.wasm",
-    "version": "0.0.1"
+    "version": "0.47.0"
   },
   "dprint-plugin-markdown": {
-    "cargoHash": "",
+    "cargoHash": "sha256-r+Qn5PdfZsY7aS8AP6/KqmM4q9uQi8aFfvEPsGzyHlI=",
     "description": "Markdown code formatter",
-    "hash": "sha256-L00RVpbt/PZWopWK9RGnzYQcsyNgqce2iCqmb2BVb1U=",
+    "hash": "sha256-38xqsdltP50WhdaaL5wEX+dtTrVNR2RTsYF0ks3QFKI=",
     "initConfig": {
       "configExcludes": [],
       "configKey": "markdown",
       "fileExtensions": [
-        "md"
+        "md",
+        "mkd",
+        "mdwn",
+        "mkdn",
+        "mdown",
+        "markdown"
       ]
     },
     "owner": "dprint",
     "repo": "dprint-plugin-markdown",
-    "rev": "77d5c8a47d06869dc78473d647e3450e1e2c82b6",
+    "rev": "9a4e5a9c836a3005acdd4eee9208864ddc3b9960",
     "updateUrl": "https://plugins.dprint.dev/dprint/markdown/latest.json",
-    "url": "https://plugins.dprint.dev/markdown-0.20.0.wasm",
-    "version": "0.20.0"
+    "version": "0.31.1"
   },
   "dprint-plugin-oxc": {
-    "cargoHash": "",
-    "description": "Oxc (JS/TS) wrapper plugin",
-    "hash": "sha256-biWeVE2j6/K0zp/TZrwh9r6Go77Mvn4SWXoduOX8lY0=",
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
     "owner": "dprint",
     "repo": "dprint-plugin-oxc",
-    "rev": "c16dbd50fd339fa77c9001ea5a248507b728fbc5",
+    "rev": "3d9b890e1fb5a41b1b1f094bf0358413a40be607",
     "updateUrl": "https://plugins.dprint.dev/dprint/oxc/latest.json",
-    "url": "https://plugins.dprint.dev/oxc-0.2.0.wasm",
-    "version": "0.2.0"
+    "version": "0.56.0"
   },
   "dprint-plugin-ruff": {
-    "cargoHash": "",
+    "cargoHash": "sha256-+cpc6pBHe+VTSbpaVITfLjF6Q1y2H1KJV6iv5h8G7tM=",
     "description": "Ruff (Python) wrapper plugin",
-    "hash": "sha256-97tNZb+Eds+NbnUIpZrQVq6vd0nth3GeqmlfdAmmJIg=",
+    "hash": "sha256-zOYYXuRnta4TmDvfN59O4NNYxlE3D/cngFeps0CYvNM=",
     "initConfig": {
       "configExcludes": [],
       "configKey": "ruff",
@@ -156,15 +183,14 @@
     },
     "owner": "dprint",
     "repo": "dprint-plugin-ruff",
-    "rev": "d5e2c7f3070dcd3c9eb726943e3c711bbd0ac4b5",
+    "rev": "b7808391249a8e78bdc051804bbc5bcf4f62c0ba",
     "updateUrl": "https://plugins.dprint.dev/dprint/ruff/latest.json",
-    "url": "https://plugins.dprint.dev/ruff-0.6.12.wasm",
-    "version": "0.6.12"
+    "version": "0.12.8"
   },
   "dprint-plugin-toml": {
-    "cargoHash": "",
+    "cargoHash": "sha256-/2pKq6/8XoEVG2KzVzOaPVIevgmPlk+oLrRm/Gj2cxc=",
     "description": "TOML code formatter",
-    "hash": "sha256-6QIehKchE8u6jbncClIGvufMUyiVI05mx+RzQak2fek=",
+    "hash": "sha256-ToRsGlWU8s4RvXyqv4skFauT7YA0NYDcQsBvA9KGRcQ=",
     "initConfig": {
       "configExcludes": [],
       "configKey": "toml",
@@ -174,15 +200,14 @@
     },
     "owner": "dprint",
     "repo": "dprint-plugin-toml",
-    "rev": "07383747e788015f7dbc224b7371b2bbe2f2cec5",
+    "rev": "42c9bd7f1bd94d0b21f0809d121dfa9ebd881f37",
     "updateUrl": "https://plugins.dprint.dev/dprint/toml/latest.json",
-    "url": "https://plugins.dprint.dev/toml-0.7.0.wasm",
-    "version": "0.7.0"
+    "version": "0.11.3"
   },
   "dprint-plugin-typescript": {
-    "cargoHash": "",
+    "cargoHash": "sha256-hDMZMBWkfzRb5v6/F1dMJwkCB72cndY6JCIf11Hlt54=",
     "description": "TypeScript/JavaScript code formatter",
-    "hash": "sha256-Z9YgLI51erj3jf6oyPKyJw6KmwQ/uKdt2o4cpJFAJac=",
+    "hash": "sha256-YEZ55tmSpdntDCTd/JflxTJ3DSP/m5/yypYvhD5VR2s=",
     "initConfig": {
       "configExcludes": [
         "**/node_modules"
@@ -191,6 +216,8 @@
       "fileExtensions": [
         "ts",
         "tsx",
+        "mts",
+        "cts",
         "js",
         "jsx",
         "cjs",
@@ -199,15 +226,14 @@
     },
     "owner": "dprint",
     "repo": "dprint-plugin-typescript",
-    "rev": "2c759192bb0669c47bfec8ded2ccfd92b7681a1b",
+    "rev": "d5ee856fa89a56c2bdcfbe67c42125aadac14fd9",
     "updateUrl": "https://plugins.dprint.dev/dprint/typescript/latest.json",
-    "url": "https://plugins.dprint.dev/typescript-0.95.13.wasm",
-    "version": "0.95.13"
+    "version": "0.104.2"
   },
   "g-plane-malva": {
-    "cargoHash": "",
+    "cargoHash": "sha256-IUb2y8i4ja6gyMaRe+LtU450PZd26bgHcbhcspZjrew=",
     "description": "CSS, SCSS, Sass and Less formatter",
-    "hash": "sha256-ii2+2rwineIJNFAdKh93kNVy/p+DkVUVyGxHHg8EIno=",
+    "hash": "sha256-ef4QWFFesNOBV1DhVFjKdKXGnXH9lCXZq4lbnoHyIQw=",
     "initConfig": {
       "configExcludes": [
         "**/node_modules"
@@ -222,15 +248,14 @@
     },
     "owner": "g-plane",
     "repo": "malva",
-    "rev": "85a47e9b7a3704460257fe00768433c4ebdb3494",
+    "rev": "ce587fd1f7cfcb4a7543a2beb56622ff58c6eefe",
     "updateUrl": "https://plugins.dprint.dev/g-plane/malva/latest.json",
-    "url": "https://plugins.dprint.dev/g-plane/malva-v0.15.1.wasm",
-    "version": "0.15.1"
+    "version": "0.16.2"
   },
   "g-plane-markup_fmt": {
-    "cargoHash": "",
-    "description": "HTML, Vue, Svelte, Astro, Angular, Jinja, Twig, Nunjucks, and Vento formatter",
-    "hash": "sha256-R2uMSX/e2C2oUFKyTZye4fomss+CcbxqxBpLPPVTxkE=",
+    "cargoHash": "sha256-wqDA1xWgiT856kDWJwRKlsrFpI2r64xfHkFgF8gfuWE=",
+    "description": "HTML, Vue, Svelte, Astro, Angular, Jinja, Twig, Nunjucks, Vento, Mustache, Handlebars, and XML formatter",
+    "hash": "sha256-sRBM63FGlANSUS5ecpLGfLZJtmZRVUoJR2sCiHpmc4A=",
     "initConfig": {
       "configExcludes": [],
       "configKey": "markup",
@@ -241,20 +266,30 @@
         "astro",
         "jinja",
         "jinja2",
+        "j2",
         "twig",
         "njk",
-        "vto"
+        "vto",
+        "component.html",
+        "mustache",
+        "hbs",
+        "handlebars",
+        "xml",
+        "svg",
+        "wsdl",
+        "xsd",
+        "xslt",
+        "xsl"
       ]
     },
     "owner": "g-plane",
     "repo": "markup_fmt",
-    "rev": "b47c64c50ace5b4d8aed67740af0394d2809b283",
+    "rev": "17c54e4fe0804f4b9ac5af8ada85a6695f0dcd68",
     "updateUrl": "https://plugins.dprint.dev/g-plane/markup_fmt/latest.json",
-    "url": "https://plugins.dprint.dev/g-plane/markup_fmt-v0.25.3.wasm",
-    "version": "0.25.3"
+    "version": "0.28.0"
   },
   "g-plane-pretty_graphql": {
-    "cargoHash": "",
+    "cargoHash": "sha256-nhq0UM8Mk810Aof4sDFRy59r5zF4+kIW+SBj88s2+UU=",
     "description": "GraphQL formatter",
     "hash": "sha256-MruGPMEx3hJxonuNY+BpcPum22oBHIPtCMTNBpkr+o8=",
     "initConfig": {
@@ -269,11 +304,10 @@
     "repo": "pretty_graphql",
     "rev": "da2086dc9a1aa08f18ac2db3e7bffc43c46cd24c",
     "updateUrl": "https://plugins.dprint.dev/g-plane/pretty_graphql/latest.json",
-    "url": "https://plugins.dprint.dev/g-plane/pretty_graphql-v0.2.3.wasm",
     "version": "0.2.3"
   },
   "g-plane-pretty_yaml": {
-    "cargoHash": "",
+    "cargoHash": "sha256-oT2Ci12eyF3Bf0bu9AwE5xNn81SLAD+NG8GPJ5UJKGQ=",
     "description": "YAML formatter",
     "hash": "sha256-Bbkw6a4Tjix0dDBWSdzZICuU7KUMM45XkVGG6yJ25ak=",
     "initConfig": {
@@ -288,7 +322,6 @@
     "repo": "pretty_yaml",
     "rev": "8692d450e21b6dd8a573e561776e102cb5fdb171",
     "updateUrl": "https://plugins.dprint.dev/g-plane/pretty_yaml/latest.json",
-    "url": "https://plugins.dprint.dev/g-plane/pretty_yaml-v0.6.0.wasm",
     "version": "0.6.0"
   }
 }
