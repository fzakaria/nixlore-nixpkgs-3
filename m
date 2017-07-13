From: "Mitsuhiro Nakamura" <m.nacamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Revert "r-pbdZMQ: fix Darwin install"
Date: Thu, 13 Jul 2017 15:15:46 +0000
Message-ID: <27358.patch.157078277706@nixpkgs.nixlore.dev>
In-Reply-To: <27358@nixpkgs.nixlore.dev>
References: <27358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27358/commits/157078277706e8f5134c7fb0ab3fcfefdaf00f10
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit e9e09b1305de64b9c02a4719a2428f9c8ef5df45.
---
 pkgs/development/r-modules/default.nix        |  4 --
 .../r-modules/patches/pbdZMQ.patch            | 42 -------------------
 2 files changed, 46 deletions(-)
 delete mode 100644 pkgs/development/r-modules/patches/pbdZMQ.patch

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 5aba67cd252d..7354f5e5715d 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -837,10 +837,6 @@ let
       preConfigure = "export V8_INCLUDES=${pkgs.v8}/include";
     });
 
-    pbdZMQ = old.pbdZMQ.overrideDerivation (attrs: {
-      patches = [ ./patches/pbdZMQ.patch ];
-    });
-
   };
 in
   self
diff --git a/pkgs/development/r-modules/patches/pbdZMQ.patch b/pkgs/development/r-modules/patches/pbdZMQ.patch
deleted file mode 100644
index 115d9cd1cb06..000000000000
--- a/pkgs/development/r-modules/patches/pbdZMQ.patch
+++ /dev/null
@@ -1,42 +0,0 @@
-diff -ru -x '*~' pbdZMQ_orig/R/zzz.r.in pbdZMQ/R/zzz.r.in
---- pbdZMQ_orig/R/zzz.r.in	2017-07-12 23:46:22.000000000 +0900
-+++ pbdZMQ/R/zzz.r.in	2017-07-12 23:58:24.000000000 +0900
-@@ -31,7 +31,7 @@
-   ### Overwrite RPATH from the shared library installed to the destination.
-   if(Sys.info()[['sysname']] == "Darwin"){
-     dest <- gsub("/$", "", dn)
--    cmd.int <- system("which install_name_tool", intern = TRUE)
-+    cmd.int <- "install_name_tool"
-     fn.pbdZMQ.so <- file.path(dest, "pbdZMQ.so")
-     fn.libzmq.4.dylib <- file.path(dest, "libzmq.4.dylib")
- 
-@@ -40,7 +40,7 @@
-        file.exists(fn.libzmq.4.dylib)){
- 
-       ### Check orginal path.
--      cmd.ot <- system("which otool", intern = TRUE)
-+      cmd.ot <- "otool"
-       # if(length(grep("otool", cmd.ot)) > 0){
-         rpath <- system(paste(cmd.ot, " -L ", fn.pbdZMQ.so, sep = ""),
-                         intern = TRUE)
-diff -ru -x '*~' pbdZMQ_orig/src/install.libs.R pbdZMQ/src/install.libs.R
---- pbdZMQ_orig/src/install.libs.R	2017-07-12 23:46:45.000000000 +0900
-+++ pbdZMQ/src/install.libs.R	2017-07-12 23:40:44.000000000 +0900
-@@ -14,7 +14,7 @@
-   ### For Mac OSX 10.10 Yosemite and when "internal ZMQ" is asked.
-   ### Overwrite RPATH from the shared library installed to the destination.
-   if(Sys.info()[['sysname']] == "Darwin" && ("libzmq.4.dylib" %in% files)){
--    cmd.int <- system("which install_name_tool", intern = TRUE)
-+    cmd.int <- "install_name_tool"
-     fn.pbdZMQ.so <- file.path(dest, "pbdZMQ.so")
-     fn.libzmq.4.dylib <- file.path(dest, "libzmq.4.dylib")
- 
-@@ -22,7 +22,7 @@
-        file.exists(fn.pbdZMQ.so) &&
-        file.exists(fn.libzmq.4.dylib)){
- 
--      cmd.ot <- system("which otool", intern = TRUE) 
-+      cmd.ot <- "otool"
-       if(length(grep("otool", cmd.ot)) > 0){
-         rpath <- system(paste(cmd.ot, " -L ", fn.pbdZMQ.so, sep = ""),
-                         intern = TRUE)
