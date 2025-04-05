From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gimp3: init at 3.0.2
Date: Sat, 05 Apr 2025 15:48:29 +0000
Message-ID: <67576.c2780866539@nixpkgs.nixlore.dev>
In-Reply-To: <67576@nixpkgs.nixlore.dev>
References: <67576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67576#issuecomment-2780866539
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found some warning from configure (not sure how relevant they are):
```
Library backtrace found: NO
Library socket found: NO
Run-time dependency libunwind found: NO (tried pkgconfig and cmake)
Library execinfo found: NO
Has header "qoi.h" : NO
Program xdg-email found: NO
Program xmllint found: NO
Program flex found: NO
Program bison found: NO
```
```patch
diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
index e8a839dc263b..78557179cf33 100644
--- a/pkgs/applications/graphics/gimp/default.nix
+++ b/pkgs/applications/graphics/gimp/default.nix
@@ -68,6 +68,14 @@
   desktopToDarwinBundle,
   AppKit,
   Cocoa,
+  libbacktrace,
+  libexecinfo,
+  libunwind,
+  libxml2,
+  qoi,
+  xdg-utils,
+  flex,
+  bison,
 }:
 
 let
@@ -186,6 +194,14 @@ stdenv.mkDerivation (finalAttrs: {
       libmypaint
       mypaint-brushes1
 
+      libbacktrace
+      libexecinfo
+      libunwind
+      libxml2
+      qoi
+      flex
+      bison
+
       # New file dialogue crashes with “Icon 'image-missing' not present in theme Symbolic” without an icon theme.
       adwaita-icon-theme
 
@@ -199,6 +215,7 @@ stdenv.mkDerivation (finalAttrs: {
 
       # for JavaScript plug-ins
       gjs
+      xdg-utils
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       llvmPackages.openmp
```
I could not find the `socket` sadly

Here is a screenshot of gimp with one of QOI sample images:

![image](https://github.com/user-attachments/assets/91f546fd-d26c-4477-9d9b-eb8e9869e1f5)

##

Lastly, I get this strange log when closing the application:
```
Failed writing to '/home/sigmanificient/.config/GIMP/3.0/shortcutsrc': Error opening file “/home/sigmanificient/.config/GIMP/3.0/shortcutsrc”: Permission denied
```
but the file exists, and contain the following:
```

(action "file-print-gtk" "<Primary>p")
```
