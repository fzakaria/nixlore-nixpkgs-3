From: "locnide" <locnide@alpaga.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.panel: 1.10.0 -> 1.11.2
Date: Mon, 07 Dec 2026 23:34:50 +0000
Message-ID: <599003.patch.cb268f5a7484@nixpkgs.nixlore.dev>
In-Reply-To: <599003@nixpkgs.nixlore.dev>
References: <599003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599003/commits/cb268f5a7484e721fcbeaa8a3fcfb6dba9fe4f68
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/panel/default.nix          | 57 +++++++++++++++++--
 1 file changed, 53 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/panel/default.nix b/pkgs/development/python-modules/panel/default.nix
index f5c53cf3b6d6..1eebd130959c 100644
--- a/pkgs/development/python-modules/panel/default.nix
+++ b/pkgs/development/python-modules/panel/default.nix
@@ -5,27 +5,43 @@
 
   # dependencies
   bokeh,
+  django,
+  fastapi,
+  holoviews,
+  jupyterlab,
+  libcst,
   linkify-it-py,
-  markdown-it-py,
   markdown,
+  markdown-it-py,
+  matplotlib,
   mdit-py-plugins,
+  mypy,
   narwhals,
   nh3,
   packaging,
   pandas,
+  pandas-stubs,
   panel-material-ui,
   param,
+  pillow,
+  plotly,
   pyviz-comms,
   requests,
   tqdm,
+  types-markdown,
+  types-psutil,
+  types-requests,
+  types-tqdm,
   typing-extensions,
+  uvicorn,
+  watchfiles,
 
   withMaterialUi ? true,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "panel";
-  version = "1.10.0";
+  version = "1.11.2";
   format = "wheel";
 
   # We fetch a wheel because it contains ~75 pre-built javascript dependencies
@@ -33,7 +49,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     inherit (finalAttrs) pname version;
     format = "wheel";
-    hash = "sha256-Fcnyu1hWep42oiOWyzh3bfd+sMxSzZqZzrt4QksDY8A=";
+    hash = "sha256-cPhdh6mZJ76reoRJR0Ys4C2+ZBzA6vrO1o5Qbla0K/U=";
     dist = "py3";
     python = "py3";
   };
@@ -51,7 +67,6 @@ buildPythonPackage (finalAttrs: {
     narwhals
     nh3
     packaging
-    pandas
     param
     pyviz-comms
     requests
@@ -60,6 +75,40 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ lib.optionals withMaterialUi [ panel-material-ui ];
 
+  optional-dependencies = {
+    dev = [
+      libcst
+      watchfiles
+    ];
+    django = [
+      django
+      uvicorn
+    ];
+    fastapi = [
+      fastapi
+    ];
+    migrate = [
+      libcst
+    ];
+    mypy = [
+      mypy
+      pandas-stubs
+      types-markdown
+      types-psutil
+      types-requests
+      types-tqdm
+      typing-extensions
+    ];
+    recommended = [
+      holoviews
+      jupyterlab
+      matplotlib
+      pandas
+      pillow
+      plotly
+    ];
+  };
+
   pythonImportsCheck = [ "panel" ];
 
   # No tests in wheel
