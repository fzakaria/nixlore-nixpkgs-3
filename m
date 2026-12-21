From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dprint-plugins: update plugins
Date: Mon, 21 Dec 2026 06:16:24 +0000
Message-ID: <605357.patch.2302f3c1fea2@nixpkgs.nixlore.dev>
In-Reply-To: <605357@nixpkgs.nixlore.dev>
References: <605357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605357/commits/2302f3c1fea2f223228c64cad998a792c3bf51f3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates:
- dprint-plugin-dockerfile: 0.3.3 -> 0.11.0
- dprint-plugin-json: 0.21.1 -> 0.28.3
- dprint-plugin-jupyter: 0.2.1 -> 0.6.4
- dprint-plugin-markdown: 0.20.0 -> 0.31.1
- dprint-plugin-ruff: 0.6.12 -> 0.12.8
- dprint-plugin-toml: 0.7.0 -> 0.11.3
- dprint-plugin-typescript: 0.95.13 -> 0.104.2
- g-plane-malva: 0.15.1 -> 0.16.2
- g-plane-markup_fmt: 0.25.3 -> 0.28.0

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit 5371b4581a5db7a195aacbbfc5a497e3d0992f9e)
---
 pkgs/by-name/dp/dprint/plugins/plugins.json | 107 ++++++++++++--------
 1 file changed, 65 insertions(+), 42 deletions(-)

diff --git a/pkgs/by-name/dp/dprint/plugins/plugins.json b/pkgs/by-name/dp/dprint/plugins/plugins.json
index a404643f48ba..a91d1909696f 100644
--- a/pkgs/by-name/dp/dprint/plugins/plugins.json
+++ b/pkgs/by-name/dp/dprint/plugins/plugins.json
@@ -28,45 +28,50 @@
     "version": "0.16.2"
   },
   "dprint-plugin-dockerfile": {
-    "cargoHash": "sha256-ryeksOSp802dtyMPDI+C9E8N/HiFnVZAz64PH4DGIp0=",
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
-    "version": "0.3.3"
+    "version": "0.11.0"
   },
   "dprint-plugin-json": {
-    "cargoHash": "sha256-0RJVwNPCPvnG+txfjxwOdibi81CZtYAIWnpkpUp51/E=",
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
-    "version": "0.21.1"
+    "version": "0.28.3"
   },
   "dprint-plugin-jupyter": {
-    "cargoHash": "sha256-n8VvGMcz6c3y4XaGkHbrQj9a9GxGi4NamxRKs8bXydE=",
+    "cargoHash": "sha256-ORY7sBY4U28s7oVG1PNOjOXqGxtP2etopJu304bq62M=",
     "description": "Jupyter notebook code block formatter",
-    "hash": "sha256-ha5gkQmjZlrtZbdiBEFgH0mDb/jwHY5eGKusXprmaNo=",
+    "hash": "sha256-iUeL47CL0tLXrN6G6s+QdIGx27mIQozBv+PHDJkqca4=",
     "initConfig": {
       "configExcludes": [],
       "configKey": "jupyter",
@@ -76,9 +81,9 @@
     },
     "owner": "dprint",
     "repo": "dprint-plugin-jupyter",
-    "rev": "926316f1e9dbe6f821e59fdce495d66ba28874d4",
+    "rev": "52cdd40fc30897799fc4734b2d05fccbc8c136cc",
     "updateUrl": "https://plugins.dprint.dev/dprint/jupyter/latest.json",
-    "version": "0.2.1"
+    "version": "0.6.4"
   },
   "dprint-plugin-mago": {
     "cargoHash": "sha256-7ixDRZ+NCY+6F4qB+OmkmGvsVuGfDELKOMyow6XVImg=",
@@ -98,21 +103,26 @@
     "version": "0.47.0"
   },
   "dprint-plugin-markdown": {
-    "cargoHash": "sha256-DgwLx9bCw93mf6YENDFv68adHQmKOEFxp15MVyToa4o=",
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
-    "version": "0.20.0"
+    "version": "0.31.1"
   },
   "dprint-plugin-oxc": {
     "cargoHash": "sha256-rU0wIt1TWNhxVjCPh/niHUSN5kPtkmDEUsUXkg2VuL0=",
@@ -160,9 +170,9 @@
     "version": "0.56.0"
   },
   "dprint-plugin-ruff": {
-    "cargoHash": "sha256-mTCBkmAuN0ENvseLpkxx+FEYrGGXF3fD3iFD2+1yroc=",
+    "cargoHash": "sha256-+cpc6pBHe+VTSbpaVITfLjF6Q1y2H1KJV6iv5h8G7tM=",
     "description": "Ruff (Python) wrapper plugin",
-    "hash": "sha256-97tNZb+Eds+NbnUIpZrQVq6vd0nth3GeqmlfdAmmJIg=",
+    "hash": "sha256-zOYYXuRnta4TmDvfN59O4NNYxlE3D/cngFeps0CYvNM=",
     "initConfig": {
       "configExcludes": [],
       "configKey": "ruff",
@@ -173,14 +183,14 @@
     },
     "owner": "dprint",
     "repo": "dprint-plugin-ruff",
-    "rev": "d5e2c7f3070dcd3c9eb726943e3c711bbd0ac4b5",
+    "rev": "b7808391249a8e78bdc051804bbc5bcf4f62c0ba",
     "updateUrl": "https://plugins.dprint.dev/dprint/ruff/latest.json",
-    "version": "0.6.12"
+    "version": "0.12.8"
   },
   "dprint-plugin-toml": {
-    "cargoHash": "sha256-MTu4rWwp/TgBG/bs0vJ11R50xs/1QN4B9AiTElVuVm0=",
+    "cargoHash": "sha256-/2pKq6/8XoEVG2KzVzOaPVIevgmPlk+oLrRm/Gj2cxc=",
     "description": "TOML code formatter",
-    "hash": "sha256-6QIehKchE8u6jbncClIGvufMUyiVI05mx+RzQak2fek=",
+    "hash": "sha256-ToRsGlWU8s4RvXyqv4skFauT7YA0NYDcQsBvA9KGRcQ=",
     "initConfig": {
       "configExcludes": [],
       "configKey": "toml",
@@ -190,14 +200,14 @@
     },
     "owner": "dprint",
     "repo": "dprint-plugin-toml",
-    "rev": "07383747e788015f7dbc224b7371b2bbe2f2cec5",
+    "rev": "42c9bd7f1bd94d0b21f0809d121dfa9ebd881f37",
     "updateUrl": "https://plugins.dprint.dev/dprint/toml/latest.json",
-    "version": "0.7.0"
+    "version": "0.11.3"
   },
   "dprint-plugin-typescript": {
-    "cargoHash": "sha256-A9D44Cl78WPgi/gTCs8sLIb4mW5cShwj9N3+u3ee1Qk=",
+    "cargoHash": "sha256-hDMZMBWkfzRb5v6/F1dMJwkCB72cndY6JCIf11Hlt54=",
     "description": "TypeScript/JavaScript code formatter",
-    "hash": "sha256-Z9YgLI51erj3jf6oyPKyJw6KmwQ/uKdt2o4cpJFAJac=",
+    "hash": "sha256-YEZ55tmSpdntDCTd/JflxTJ3DSP/m5/yypYvhD5VR2s=",
     "initConfig": {
       "configExcludes": [
         "**/node_modules"
@@ -206,6 +216,8 @@
       "fileExtensions": [
         "ts",
         "tsx",
+        "mts",
+        "cts",
         "js",
         "jsx",
         "cjs",
@@ -214,14 +226,14 @@
     },
     "owner": "dprint",
     "repo": "dprint-plugin-typescript",
-    "rev": "2c759192bb0669c47bfec8ded2ccfd92b7681a1b",
+    "rev": "d5ee856fa89a56c2bdcfbe67c42125aadac14fd9",
     "updateUrl": "https://plugins.dprint.dev/dprint/typescript/latest.json",
-    "version": "0.95.13"
+    "version": "0.104.2"
   },
   "g-plane-malva": {
-    "cargoHash": "sha256-XO9JfGxG85Z9AFNujn5Z0fhQFauEUanjAdSwLP1flpw=",
+    "cargoHash": "sha256-IUb2y8i4ja6gyMaRe+LtU450PZd26bgHcbhcspZjrew=",
     "description": "CSS, SCSS, Sass and Less formatter",
-    "hash": "sha256-ii2+2rwineIJNFAdKh93kNVy/p+DkVUVyGxHHg8EIno=",
+    "hash": "sha256-ef4QWFFesNOBV1DhVFjKdKXGnXH9lCXZq4lbnoHyIQw=",
     "initConfig": {
       "configExcludes": [
         "**/node_modules"
@@ -236,14 +248,14 @@
     },
     "owner": "g-plane",
     "repo": "malva",
-    "rev": "85a47e9b7a3704460257fe00768433c4ebdb3494",
+    "rev": "ce587fd1f7cfcb4a7543a2beb56622ff58c6eefe",
     "updateUrl": "https://plugins.dprint.dev/g-plane/malva/latest.json",
-    "version": "0.15.1"
+    "version": "0.16.2"
   },
   "g-plane-markup_fmt": {
-    "cargoHash": "sha256-IdFeB7P8NuCsyc7B13ewJq1riwXxLGLs3WVTwOeUKzQ=",
-    "description": "HTML, Vue, Svelte, Astro, Angular, Jinja, Twig, Nunjucks, and Vento formatter",
-    "hash": "sha256-R2uMSX/e2C2oUFKyTZye4fomss+CcbxqxBpLPPVTxkE=",
+    "cargoHash": "sha256-wqDA1xWgiT856kDWJwRKlsrFpI2r64xfHkFgF8gfuWE=",
+    "description": "HTML, Vue, Svelte, Astro, Angular, Jinja, Twig, Nunjucks, Vento, Mustache, Handlebars, and XML formatter",
+    "hash": "sha256-sRBM63FGlANSUS5ecpLGfLZJtmZRVUoJR2sCiHpmc4A=",
     "initConfig": {
       "configExcludes": [],
       "configKey": "markup",
@@ -254,16 +266,27 @@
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
-    "version": "0.25.3"
+    "version": "0.28.0"
   },
   "g-plane-pretty_graphql": {
     "cargoHash": "sha256-nhq0UM8Mk810Aof4sDFRy59r5zF4+kIW+SBj88s2+UU=",
