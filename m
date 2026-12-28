From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wapiti: 3.3.2 -> 3.3.8
Date: Mon, 28 Dec 2026 23:14:11 +0000
Message-ID: <608712.patch.024d208391af@nixpkgs.nixlore.dev>
In-Reply-To: <608712@nixpkgs.nixlore.dev>
References: <608712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608712/commits/024d208391afbff752e03f09272d30e499063dee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wapiti-scanner/wapiti/compare/3.3.2...3.3.8

Changelog: https://github.com/wapiti-scanner/wapiti/blob/3.3.8/doc/ChangeLog_Wapiti
---
 pkgs/by-name/wa/wapiti/package.nix | 31 +++++++++++++++---------------
 1 file changed, 15 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/wa/wapiti/package.nix b/pkgs/by-name/wa/wapiti/package.nix
index f77506c4a8d3..d47fecfca43d 100644
--- a/pkgs/by-name/wa/wapiti/package.nix
+++ b/pkgs/by-name/wa/wapiti/package.nix
@@ -11,46 +11,40 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "wapiti";
-  version = "3.3.2";
+  version = "3.3.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wapiti-scanner";
     repo = "wapiti";
     tag = finalAttrs.version;
-    hash = "sha256-gnZdNm6XZ2QiSppFAyCqbnpMiy06+qofVnWyUIEwDMI=";
+    hash = "sha256-H3SqWMdx4e2/5t1yosaVVq7zB2quA+LnWw1ol9mRV1A=";
   };
 
   pythonRelaxDeps = true;
 
+  # The distribution is named wapiti3 upstream, but the package and command are named wapiti.
+  dontCheckPythonMetadata = true;
+
   build-system = with python3Packages; [ setuptools ];
 
   dependencies = with python3Packages; [
-    aiocache
-    aiohttp
     aiosqlite
     beautifulsoup4
-    browser-cookie3
+    brotli
+    cryptography
     dnspython
     h11
     httpcore
     httpx
     httpx-ntlm
-    humanize
-    loguru
+    idna
     mako
-    markupsafe
-    mitmproxy
-    msgpack
     packaging
     playwright
-    pyasn1
+    socksio
     sqlalchemy
     tld
-    typing-extensions
-    urwid
-    yaswfp
-    wapiti-arsenic
     wapiti-swagger
   ];
 
@@ -66,10 +60,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
     ]
     ++ [
       php
-      versionCheckHook
       writableTmpDirAsHomeHook
     ];
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  doInstallCheck = true;
+
   disabledTests = [
     # Tests requires network access
     "test_attr"
