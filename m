From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.fastapi: share common extras
Date: Thu, 24 Dec 2026 00:58:51 +0000
Message-ID: <606723.patch.a32ad73dfff6@nixpkgs.nixlore.dev>
In-Reply-To: <606723@nixpkgs.nixlore.dev>
References: <606723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606723/commits/a32ad73dfff673b223ac069931b23340772d3fcd
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fastapi/default.nix        | 83 ++++++++-----------
 1 file changed, 34 insertions(+), 49 deletions(-)

diff --git a/pkgs/development/python-modules/fastapi/default.nix b/pkgs/development/python-modules/fastapi/default.nix
index d6151e453dde..da5ff57c451f 100644
--- a/pkgs/development/python-modules/fastapi/default.nix
+++ b/pkgs/development/python-modules/fastapi/default.nix
@@ -15,10 +15,11 @@
   typing-inspection,
 
   # tests
-  anyio,
   a2wsgi,
+  anyio,
   dirty-equals,
   flask,
+  gitMinimal,
   httpx2,
   inline-snapshot,
   logfire,
@@ -31,7 +32,6 @@
 
   # optional-dependencies
   fastapi-cli,
-  gitMinimal,
   httpx,
   jinja2,
   itsdangerous,
@@ -77,58 +77,43 @@ buildPythonPackage (finalAttrs: {
     "opentelemetry-api"
   ];
 
-  optional-dependencies = {
-    all = [
-      fastapi-cli
-      httpx
-      jinja2
-      python-multipart
-      itsdangerous
-      pyyaml
-      email-validator
-      uvicorn
-      pydantic-settings
-      pydantic-extra-types
-      opentelemetry-sdk
-      opentelemetry-exporter-otlp-proto-http
-    ]
-    ++ fastapi-cli.optional-dependencies.standard
-    ++ uvicorn.optional-dependencies.standard;
-    opentelemetry = [
-      opentelemetry-sdk
-      opentelemetry-exporter-otlp-proto-http
-    ];
-    standard = [
-      fastapi-cli
+  optional-dependencies =
+    let
+      opentelemetry = [
+        opentelemetry-sdk
+        opentelemetry-exporter-otlp-proto-http
+      ];
+      common = [
+        fastapi-cli
+        httpx
+        jinja2
+        python-multipart
+        email-validator
+        uvicorn
+        pydantic-settings
+        pydantic-extra-types
+      ]
+      ++ uvicorn.optional-dependencies.standard;
+    in
+    {
+      inherit opentelemetry;
+      all =
+        common
+        ++ opentelemetry
+        ++ fastapi-cli.optional-dependencies.standard
+        ++ [
+          itsdangerous
+          pyyaml
+        ];
       # FIXME package fastar
-      httpx
-      jinja2
-      python-multipart
-      email-validator
-      uvicorn
-      pydantic-settings
-      pydantic-extra-types
-    ]
-    ++ fastapi-cli.optional-dependencies.standard
-    ++ uvicorn.optional-dependencies.standard;
-    standard-no-fastapi-cloud-cli = [
-      fastapi-cli
-      httpx
-      jinja2
-      python-multipart
-      email-validator
-      uvicorn
-      pydantic-settings
-      pydantic-extra-types
-    ]
-    ++ fastapi-cli.optional-dependencies.standard-no-fastapi-cloud-cli
-    ++ uvicorn.optional-dependencies.standard;
-  };
+      standard = common ++ fastapi-cli.optional-dependencies.standard;
+      standard-no-fastapi-cloud-cli =
+        common ++ fastapi-cli.optional-dependencies.standard-no-fastapi-cloud-cli;
+    };
 
   nativeCheckInputs = [
     a2wsgi
     anyio
-    a2wsgi
     dirty-equals
     flask
     gitMinimal
