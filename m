From: "Thomas Strobel" <ts468@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apparmor: wrap apparmor utils
Date: Tue, 08 Sep 2015 10:25:13 +0000
Message-ID: <9721.patch.afdcdf432e6c@nixpkgs.nixlore.dev>
In-Reply-To: <9721@nixpkgs.nixlore.dev>
References: <9721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9721/commits/afdcdf432e6c2650d937915a958ce5132e5a1cd3
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/apparmor/2.9/default.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/apparmor/2.9/default.nix b/pkgs/os-specific/linux/apparmor/2.9/default.nix
index 1b1d9a3d1ca2..dc14392ba9e8 100644
--- a/pkgs/os-specific/linux/apparmor/2.9/default.nix
+++ b/pkgs/os-specific/linux/apparmor/2.9/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, autoconf, automake, libtool, pkgconfig, perl, which
-, glibc, flex, bison, python27, swig, dbus, pam
+, glibc, flex, bison, python27, swig, dbus, pam, makeWrapper, python27Packages
 }:
 
 let
@@ -73,6 +73,9 @@ let
       python27
       libapparmor
       which
+      makeWrapper
+      python27Packages.readline
+      perl
     ];
 
     prePatch = prePatchCommon;
@@ -82,8 +85,17 @@ let
       make LANGS=""
     '';
 
-    installPhase = ''
+    installPhase = 
+    let
+      perlVersion = (builtins.parseDrvName perl.name).version;
+    in ''
       make install LANGS="" DESTDIR="$out" BINDIR="$out/bin" VIM_INSTALL_PATH="$out/share" PYPREFIX=""
+      for i in $out/bin/aa-{audit,autodep,cleanprof,complain,disable,enforce,genprof,logprof,mergeprof,status,unconfined}; do
+        wrapProgram $i --set PYTHONPATH "$(toPythonPath $out)" --prefix PYTHONPATH : "$PYTHONPATH"
+      done
+      for i in $out/bin/aa-{exec,notify}; do
+        wrapProgram $i --set PERL5LIB "${libapparmor}/lib/perl5/${perlVersion}/${stdenv.system}-thread-multi/"
+      done
     '';
 
     meta = apparmor-meta "user-land utilities";
