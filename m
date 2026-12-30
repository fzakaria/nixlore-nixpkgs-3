From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onlyoffice-documentserver: fix building
Date: Wed, 30 Dec 2026 10:30:18 +0000
Message-ID: <609382.patch.ddeb0d5d0e33@nixpkgs.nixlore.dev>
In-Reply-To: <609382@nixpkgs.nixlore.dev>
References: <609382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609382/commits/ddeb0d5d0e3367e68566ef4aa31e68a2ea1462cc
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hold back nodejs for now due to SlowBuffer usage
in `buffer-equal-constant-time`, that went away in node 25

some gixy failures but that's a separate issue, workaround
`services.nginx.checkConfig.enable = false`

fixes #607576
---
 .../doctrenderer-v8-parseJson.patch           | 48 +++++++++++++++++++
 .../on/onlyoffice-documentserver/package.nix  |  4 ++
 .../on/onlyoffice-documentserver/x2t.nix      | 38 ++++++++++++++-
 3 files changed, 89 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/on/onlyoffice-documentserver/doctrenderer-v8-parseJson.patch

diff --git a/pkgs/by-name/on/onlyoffice-documentserver/doctrenderer-v8-parseJson.patch b/pkgs/by-name/on/onlyoffice-documentserver/doctrenderer-v8-parseJson.patch
new file mode 100644
index 000000000000..054ff7e74125
--- /dev/null
+++ b/pkgs/by-name/on/onlyoffice-documentserver/doctrenderer-v8-parseJson.patch
@@ -0,0 +1,48 @@
+diff --git a/DesktopEditor/doctrenderer/js_internal/v8/inspector/inspector.cpp b/DesktopEditor/doctrenderer/js_internal/v8/inspector/inspector.cpp
+index 9b50dfccba..05acbb42e7 100644
+--- a/DesktopEditor/doctrenderer/js_internal/v8/inspector/inspector.cpp
++++ b/DesktopEditor/doctrenderer/js_internal/v8/inspector/inspector.cpp
+@@ -28,7 +28,7 @@ namespace NSJSBase
+ 
+ 	void CInspector::onMessage(std::string& sMessage)
+ 	{
+-		v8::Local<v8::Object> oJsonObject = parseJson(m_pIsolate->GetCurrentContext(), sMessage);
++		v8::Local<v8::Object> oJsonObject = parseJson(m_pIsolate, sMessage);
+ 
+ 		if (!oJsonObject.IsEmpty())
+ 		{
+diff --git a/DesktopEditor/doctrenderer/js_internal/v8/inspector/utils.cpp b/DesktopEditor/doctrenderer/js_internal/v8/inspector/utils.cpp
+index 6979a078f7..77025a4f66 100644
+--- a/DesktopEditor/doctrenderer/js_internal/v8/inspector/utils.cpp
++++ b/DesktopEditor/doctrenderer/js_internal/v8/inspector/utils.cpp
+@@ -24,14 +24,14 @@ namespace NSJSBase
+ 		return { pStringView, str.length() };
+ 	}
+ 
+-	v8::Local<v8::Object> parseJson(const v8::Local<v8::Context>& context, const std::string& sJson)
++	v8::Local<v8::Object> parseJson(v8::Isolate* pIsolate, const std::string& sJson)
+ 	{
+-		v8::MaybeLocal<v8::Value> jsonValue = v8::JSON::Parse(context, CreateV8String(context->GetIsolate(), sJson));
++		v8::MaybeLocal<v8::Value> jsonValue = v8::JSON::Parse(pIsolate->GetCurrentContext(), CreateV8String(pIsolate, sJson));
+ 		if (jsonValue.IsEmpty())
+ 		{
+ 			return v8::Local<v8::Object>();
+ 		}
+-		return jsonValue.ToLocalChecked()->ToObject(context).ToLocalChecked();
++		return jsonValue.ToLocalChecked()->ToObject(pIsolate->GetCurrentContext()).ToLocalChecked();
+ 	}
+ 
+ 	std::string getPropertyFromJson(v8::Isolate* pIsolate, const v8::Local<v8::Object>& jsonObject, const std::string& sPropertyName)
+diff --git a/DesktopEditor/doctrenderer/js_internal/v8/inspector/utils.h b/DesktopEditor/doctrenderer/js_internal/v8/inspector/utils.h
+index a4142872f7..51635f3d0e 100644
+--- a/DesktopEditor/doctrenderer/js_internal/v8/inspector/utils.h
++++ b/DesktopEditor/doctrenderer/js_internal/v8/inspector/utils.h
+@@ -13,7 +13,7 @@ namespace NSJSBase
+ 	// convert std::string to v8_inspector::StringView
+ 	v8_inspector::StringView convertToStringView(const std::string& str);
+ 	// get JSON object from JSON-string
+-	v8::Local<v8::Object> parseJson(const v8::Local<v8::Context>& context, const std::string& sJson);
++	v8::Local<v8::Object> parseJson(v8::Isolate* pIsolate, const std::string& sJson);
+ 	// get specified property value from JSON object
+ 	std::string getPropertyFromJson(v8::Isolate* pIsolate, const v8::Local<v8::Object>& jsonObject, const std::string& sPropertyName);
+ 
diff --git a/pkgs/by-name/on/onlyoffice-documentserver/package.nix b/pkgs/by-name/on/onlyoffice-documentserver/package.nix
index 4e0d10416ed5..236e1eb40503 100644
--- a/pkgs/by-name/on/onlyoffice-documentserver/package.nix
+++ b/pkgs/by-name/on/onlyoffice-documentserver/package.nix
@@ -9,6 +9,7 @@
   lib,
   lndir,
   nixosTests,
+  nodejs_24,
   pkg-config,
   runCommand,
   stdenv,
@@ -53,6 +54,7 @@ let
     src = server-src;
     sourceRoot = "${finalAttrs.src.name}/Common";
     npmDepsHash = "sha256-zFGqDtnNFzXCwp6uvK04GDMRG6BATv6ti3Wi8ikLjBU=";
+    nodejs = nodejs_24;
     dontNpmBuild = true;
     postPatch = ''
       # https://github.com/ONLYOFFICE/build_tools/blob/ef8153c053bed41909ceb0762b124f8fe7faa0a7/scripts/build_server.py#L34
@@ -74,6 +76,7 @@ let
     ];
     npmDepsHash = "sha256-xpissa3UVBdQcFcRmW33lV+NSihKuNMDvEk3JAVijhc=";
     npmFlags = [ "--loglevel=verbose" ];
+    nodejs = nodejs_24;
     dontNpmBuild = true;
     postInstall = ''
       # it would be neater if this were a 'ln -s', but this is not possible
@@ -94,6 +97,7 @@ let
     sourceRoot = "${finalAttrs.src.name}/FileConverter";
 
     npmDepsHash = "sha256-zGLZBbQYV2z0HgQKISKVhclRKbMB8RYEX13H0mB6qJw=";
+    nodejs = nodejs_24;
 
     dontNpmBuild = true;
 
diff --git a/pkgs/by-name/on/onlyoffice-documentserver/x2t.nix b/pkgs/by-name/on/onlyoffice-documentserver/x2t.nix
index 52f753a3566b..03949b2bccbf 100644
--- a/pkgs/by-name/on/onlyoffice-documentserver/x2t.nix
+++ b/pkgs/by-name/on/onlyoffice-documentserver/x2t.nix
@@ -1,4 +1,5 @@
 {
+  abseil-cpp,
   autoconf,
   automake,
   boost,
@@ -13,13 +14,18 @@
   libde265,
   icu,
   lib,
-  nodejs-slim,
+  # code changes needed to go to 25 which
+  # removes SlowBuffer
+  nodejs-slim_24,
+  nodejs_24,
   openssl,
   pkg-config,
   python3,
   qt5,
   runCommand,
+  simdutf,
   stdenv,
+  temporal_capi,
   writers,
   writeScript,
   onlyoffice-documentserver,
@@ -27,6 +33,7 @@
 }:
 
 let
+  nodejs-slim = nodejs-slim_24;
   openssl' = openssl.override {
     enableMD2 = true;
     static = true;
@@ -180,6 +187,7 @@ let
     sourceRoot = "${finalAttrs.src.name}/vendor/framework7-react";
 
     npmDepsHash = "sha256-EBUseLFZ5Hc1DHRWL/2erOjlxfm4wHgyIURi5XTXNP8=";
+    nodejs = nodejs_24;
 
     dontNpmBuild = true;
 
@@ -241,6 +249,7 @@ let
     ];
 
     npmDepsHash = "sha256-n+qrL5yseBLKtszhoxNSeqsoGtxnhXJox/r+WRpy5ZY=";
+    nodejs = nodejs_24;
 
     nativeBuildInputs = [
       autoconf
@@ -709,6 +718,7 @@ let
       # https://github.com/ONLYOFFICE/core/pull/1631
       ./doctrenderer-format-security.patch
       ./doctrenderer-v8-iterator.patch
+      ./doctrenderer-v8-parseJson.patch
       ./fontengine-format-security.patch
       ./v8_updates.patch
       ./common-v8-no-compress-pointers.patch
@@ -889,12 +899,25 @@ let
       pdffile
       xpsfile
       djvufile
+
+      abseil-cpp
+      simdutf
+      temporal_capi
     ];
     qmakeFlags =
       qmakeFlags
       ++ icuQmakeFlags
       ++ [
+        "QMAKE_LFLAGS+=-labsl_hash"
+        "QMAKE_LFLAGS+=-labsl_raw_hash_set"
+        "QMAKE_LFLAGS+=-labsl_kernel_timeout_internal"
+        "QMAKE_LFLAGS+=-labsl_str_format_internal"
+        "QMAKE_LFLAGS+=-labsl_synchronization"
+        "QMAKE_LFLAGS+=-labsl_throw_delegate"
+        "QMAKE_LFLAGS+=-labsl_time_zone"
         "QMAKE_LFLAGS+=-licui18n"
+        "QMAKE_LFLAGS+=-lsimdutf"
+        "QMAKE_LFLAGS+=-ltemporal_capi"
       ];
     preConfigure = ''
       source ${fixIcu}
@@ -975,12 +998,25 @@ buildCoreComponent "X2tConverter/build/Qt" {
     odfformatlib
     starmath
     ooxmlsignature
+
+    abseil-cpp
+    simdutf
+    temporal_capi
   ];
   qmakeFlags =
     qmakeFlags
     ++ icuQmakeFlags
     ++ [
+      "QMAKE_LFLAGS+=-labsl_hash"
+      "QMAKE_LFLAGS+=-labsl_raw_hash_set"
+      "QMAKE_LFLAGS+=-labsl_kernel_timeout_internal"
+      "QMAKE_LFLAGS+=-labsl_str_format_internal"
+      "QMAKE_LFLAGS+=-labsl_synchronization"
+      "QMAKE_LFLAGS+=-labsl_throw_delegate"
+      "QMAKE_LFLAGS+=-labsl_time_zone"
       "QMAKE_LFLAGS+=-licui18n"
+      "QMAKE_LFLAGS+=-lsimdutf"
+      "QMAKE_LFLAGS+=-ltemporal_capi"
       "X2tConverter.pro"
     ];
   preConfigure = ''
