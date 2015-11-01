From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tkinter problem on darwin
Date: Sun, 01 Nov 2015 02:41:44 +0000
Message-ID: <10667.c152789059@nixpkgs.nixlore.dev>
In-Reply-To: <10667@nixpkgs.nixlore.dev>
References: <10667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10667#issuecomment-152789059
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this with the latest master and new pure darwin stdenv with the changes below. I'll flag this for ##nix-darwin for an issue to be resolved. /cc @pikajude 

```
diff --git a/pkgs/development/interpreters/python/2.7/default.nix b/pkgs/development/interpreters/python/2.7/default.nix
index 6f951bc..79cea58 100644
--- a/pkgs/development/interpreters/python/2.7/default.nix
+++ b/pkgs/development/interpreters/python/2.7/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, self, callPackage
-, bzip2, openssl, gettext
+, bzip2, openssl, gettext, darwin

 , includeModules ? false

@@ -249,7 +249,10 @@ let

     tkinter = if stdenv.isCygwin then null else (buildInternalPythonModule {
       moduleName = "tkinter";
-      deps = [ tcl tk xlibsWrapper libX11 ];
+      deps = [ tcl tk xlibsWrapper libX11 
+               darwin.apple_sdk.frameworks.Cocoa
+               darwin.apple_sdk.frameworks.Tcl
+               darwin.apple_sdk.frameworks.Tk];
     });

   } // {
diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
index 750adfe..b828e55 100644
--- a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
@@ -100,7 +100,7 @@ with frameworks; with libs; {
   SystemConfiguration     = [ CF Security ];
   TWAIN                   = [ Carbon ];
   Tcl                     = [];
-  Tk                      = [ ApplicationServices Carbon X11 ];
+  Tk                      = [ ApplicationServices Carbon ];
   VideoDecodeAcceleration = [ CF CoreVideo ];
   VideoToolbox            = [ CF CoreMedia CoreVideo ];
   WebKit                  = [ ApplicationServices Carbon JavaScriptCore OpenGL ];
diff --git a/pkgs/os-specific/darwin/apple-sdk/impure-deps.nix b/pkgs/os-specific/darwin/apple-sdk/impure-deps.nix
index 94152d1..d2d1c93 100644
--- a/pkgs/os-specific/darwin/apple-sdk/impure-deps.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/impure-deps.nix
@@ -252,6 +252,12 @@ rec {
   SecurityFoundation = [
     "/System/Library/Frameworks/SecurityFoundation.framework"
   ];
+  Tcl = [
+    "/System/Library/Frameworks/Tcl.framework"
+  ];
+  Tk = [
+    "/System/Library/Frameworks/Tk.framework"
+  ];
   Kernel = [
     "/System/Library/Frameworks/Kernel.framework"
   ];
```
