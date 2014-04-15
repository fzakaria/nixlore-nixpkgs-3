From: "Alexander Kjeldaas" <ak@formalprivacy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/40] Change some fixed timestamp to != (time_t)0
Date: Tue, 15 Apr 2014 14:02:47 +0000
Message-ID: <2281.patch.449193d67114@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281/commits/449193d67114b665f5f03fd4fcecfd17230f5142
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/perl/5.16/no-impure-config-time.patch          | 2 +-
 pkgs/development/libraries/glib/default.nix                     | 1 +
 pkgs/development/libraries/libgcrypt/no-build-timestamp.patch   | 2 +-
 .../development/libraries/libgpg-error/no-build-timestamp.patch | 2 +-
 pkgs/os-specific/linux/kernel/generic.nix                       | 2 +-
 pkgs/os-specific/linux/kernel/manual-config.nix                 | 2 +-
 6 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/interpreters/perl/5.16/no-impure-config-time.patch b/pkgs/development/interpreters/perl/5.16/no-impure-config-time.patch
index 2bf1841e9dd2..1382de70625e 100644
--- a/pkgs/development/interpreters/perl/5.16/no-impure-config-time.patch
+++ b/pkgs/development/interpreters/perl/5.16/no-impure-config-time.patch
@@ -4,7 +4,7 @@
  
  : who configured the system
  cf_time=`LC_ALL=C; LANGUAGE=C; export LC_ALL; export LANGUAGE; $date 2>&1`
-+cf_time='Thu Jan  1 00:00:00 UTC 1970'
++cf_time='Thu Jan  1 00:00:01 UTC 1970'
 +
  case "$cf_by" in
  "")
diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
index d3de4c18399b..a6f28b803421 100644
--- a/pkgs/development/libraries/glib/default.nix
+++ b/pkgs/development/libraries/glib/default.nix
@@ -99,6 +99,7 @@ stdenv.mkDerivation rec {
        sed -e '/g_subprocess_launcher_set_environ (launcher, envp);/a g_subprocess_launcher_setenv (launcher, "PATH", g_getenv("PATH"), TRUE);' -i gio/tests/gsubprocess.c
     '';
 
+  postInstall = ''rm -rvf $out/share/gtk-doc'';
   DETERMINISTIC_BUILD = 1;
 
   passthru = {
diff --git a/pkgs/development/libraries/libgcrypt/no-build-timestamp.patch b/pkgs/development/libraries/libgcrypt/no-build-timestamp.patch
index 6ae708f059d7..897773387232 100644
--- a/pkgs/development/libraries/libgcrypt/no-build-timestamp.patch
+++ b/pkgs/development/libraries/libgcrypt/no-build-timestamp.patch
@@ -5,7 +5,7 @@ diff -ur libgcrypt-1.5.3.orig/configure libgcrypt-1.5.3/configure
  
  
  BUILD_TIMESTAMP=`date -u +%Y-%m-%dT%H:%M+0000 2>/dev/null || date`
-+BUILD_TIMESTAMP=1970-01-01T00:00+0000
++BUILD_TIMESTAMP=1970-01-01T00:01+0000
  
  
  cat >>confdefs.h <<_ACEOF
diff --git a/pkgs/development/libraries/libgpg-error/no-build-timestamp.patch b/pkgs/development/libraries/libgpg-error/no-build-timestamp.patch
index c8350a278ec4..eab9d6d63ad6 100644
--- a/pkgs/development/libraries/libgpg-error/no-build-timestamp.patch
+++ b/pkgs/development/libraries/libgpg-error/no-build-timestamp.patch
@@ -5,7 +5,7 @@ diff -ur libgpg-error-1.12.orig/configure libgpg-error-1.12/configure
  
  
  BUILD_TIMESTAMP=`date -u +%Y-%m-%dT%H:%M+0000 2>/dev/null || date`
-+BUILD_TIMESTAMP=1970-01-01T00:00+0000
++BUILD_TIMESTAMP=1970-01-01T00:01+0000
  
  
  cat >>confdefs.h <<_ACEOF
diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index a15425490fa3..119d990a33de 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -58,7 +58,7 @@ let
     arch = stdenv.platform.kernelArch;
 
     useFakeTime = 1;
-    KBUILD_BUILD_TIMESTAMP = 0;
+    KBUILD_BUILD_TIMESTAMP = 1; # (time_t)1
     crossAttrs = let
         cp = stdenv.cross.platform;
       in {
diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 6501661a6256..385f4cd271e7 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -104,7 +104,7 @@ let
         buildFlagsArray+=("KBUILD_BUILD_TIMESTAMP=Thu Jan 1 00:00:01 UTC 1970")
       '';
 
-      KBUILD_BUILD_TIMESTAMP=0;
+      KBUILD_BUILD_TIMESTAMP=1; # (time_t)1
       KBUILD_BUILD_VERSION="1-NixOS";
       buildFlags = [ platform.kernelTarget ] ++ optional isModular "modules";
 
