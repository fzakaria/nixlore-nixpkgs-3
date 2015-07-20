From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] apparmor-utils: wrap python and perl scripts
Date: Mon, 20 Jul 2015 06:36:55 +0000
Message-ID: <8897.patch.fdb4633e4bca@nixpkgs.nixlore.dev>
In-Reply-To: <8897@nixpkgs.nixlore.dev>
References: <8897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8897/commits/fdb4633e4bcaf99fafe42a86455e7f9bff771cbd
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows all utilties to at least run, though most still fail
because they expect to be able to read a non-existent config file.

Also, aa-notify refuses to run due to a self-check on the filename,
which cannot be preceded by a '.'. This has to be patched or we
need to set PERL5LIB some other way.
---
 pkgs/os-specific/linux/apparmor/default.nix | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/apparmor/default.nix b/pkgs/os-specific/linux/apparmor/default.nix
index 33625cc3681d..64c6f66575b6 100644
--- a/pkgs/os-specific/linux/apparmor/default.nix
+++ b/pkgs/os-specific/linux/apparmor/default.nix
@@ -1,5 +1,5 @@
-{ stdenv, fetchurl, autoconf, autoreconfHook, automake, libtool, pkgconfig, perl, which
-, glibc, flex, bison, python27, swig, pam
+{ stdenv, fetchurl, makeWrapper, autoconf, autoreconfHook, automake, libtool, pkgconfig, perl, which
+, glibc, flex, bison, python27Packages, swig, pam
 }:
 
 let
@@ -40,7 +40,7 @@ let
       libtool
       perl
       pkgconfig
-      python27
+      python27Packages.python
       swig
       which
     ];
@@ -64,8 +64,11 @@ let
     src = apparmor-sources;
 
     buildInputs = [
-      python27
+      perl
+      python27Packages.python
+      python27Packages.readline
       libapparmor
+      makeWrapper
       which
     ];
 
@@ -74,6 +77,16 @@ let
     makeFlags = ''LANGS='';
     installFlags = ''DESTDIR=$(out) BINDIR=$(out)/bin VIM_INSTALL_PATH=$(out)/share PYPREFIX='';
 
+    postInstall = ''
+      for prog in aa-audit aa-autodep aa-cleanprof aa-complain aa-disable aa-enforce aa-genprof aa-logprof aa-mergeprof aa-status aa-unconfined ; do
+        wrapProgram $out/bin/$prog --prefix PYTHONPATH : "$out/lib/${python27Packages.python.libPrefix}/site-packages:$PYTHONPATH"
+      done
+
+      for prog in aa-exec aa-notify ; do
+        wrapProgram $out/bin/$prog --prefix PERL5LIB : "${libapparmor}/lib/perl5:$PERL5LIB"
+      done
+    '';
+
     meta = apparmor-meta "user-land utilities";
   };
 
