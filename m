From: "Alexander Kjeldaas" <ak@formalprivacy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Improve determinism for libgcrypt, libgpg-error, and busybox.
Date: Tue, 08 Apr 2014 23:17:21 +0000
Message-ID: <2177.patch.12f4ab86aee5@nixpkgs.nixlore.dev>
In-Reply-To: <2177@nixpkgs.nixlore.dev>
References: <2177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2177/commits/12f4ab86aee599514ae9cd7784d32ca27a09a735
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libgcrypt/default.nix     |  2 ++
 .../libraries/libgcrypt/no-build-timestamp.patch     | 12 ++++++++++++
 pkgs/development/libraries/libgpg-error/default.nix  |  2 ++
 .../libraries/libgpg-error/no-build-timestamp.patch  | 11 +++++++++++
 pkgs/os-specific/linux/busybox/default.nix           |  1 +
 5 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/libraries/libgcrypt/no-build-timestamp.patch
 create mode 100644 pkgs/development/libraries/libgpg-error/no-build-timestamp.patch

diff --git a/pkgs/development/libraries/libgcrypt/default.nix b/pkgs/development/libraries/libgcrypt/default.nix
index c53b5479b7b2..c2a3db55bda6 100644
--- a/pkgs/development/libraries/libgcrypt/default.nix
+++ b/pkgs/development/libraries/libgcrypt/default.nix
@@ -18,6 +18,8 @@ stdenv.mkDerivation (rec {
     make check
   '';
 
+  patches = [ ./no-build-timestamp.patch ];
+
   meta = {
     description = "GNU Libgcrypt, a general-pupose cryptographic library";
 
diff --git a/pkgs/development/libraries/libgcrypt/no-build-timestamp.patch b/pkgs/development/libraries/libgcrypt/no-build-timestamp.patch
new file mode 100644
index 000000000000..6ae708f059d7
--- /dev/null
+++ b/pkgs/development/libraries/libgcrypt/no-build-timestamp.patch
@@ -0,0 +1,12 @@
+diff -ur libgcrypt-1.5.3.orig/configure libgcrypt-1.5.3/configure
+--- libgcrypt-1.5.3.orig/configure	2013-07-25 11:22:47.000000000 +0200
++++ libgcrypt-1.5.3/configure	2014-04-09 00:17:58.659147199 +0200
+@@ -16520,6 +16520,7 @@
+ 
+ 
+ BUILD_TIMESTAMP=`date -u +%Y-%m-%dT%H:%M+0000 2>/dev/null || date`
++BUILD_TIMESTAMP=1970-01-01T00:00+0000
+ 
+ 
+ cat >>confdefs.h <<_ACEOF
+Only in libgcrypt-1.5.3: out
diff --git a/pkgs/development/libraries/libgpg-error/default.nix b/pkgs/development/libraries/libgpg-error/default.nix
index da142a957ad7..0f95884f97a2 100644
--- a/pkgs/development/libraries/libgpg-error/default.nix
+++ b/pkgs/development/libraries/libgpg-error/default.nix
@@ -10,6 +10,8 @@ stdenv.mkDerivation (rec {
 
   doCheck = true;
 
+  patches = [ ./no-build-timestamp.patch ];
+
   meta = {
     description = "Libgpg-error, a small library that defines common error values for all GnuPG components";
 
diff --git a/pkgs/development/libraries/libgpg-error/no-build-timestamp.patch b/pkgs/development/libraries/libgpg-error/no-build-timestamp.patch
new file mode 100644
index 000000000000..c8350a278ec4
--- /dev/null
+++ b/pkgs/development/libraries/libgpg-error/no-build-timestamp.patch
@@ -0,0 +1,11 @@
+diff -ur libgpg-error-1.12.orig/configure libgpg-error-1.12/configure
+--- libgpg-error-1.12.orig/configure	2013-06-24 06:42:28.000000000 +0200
++++ libgpg-error-1.12/configure	2014-04-09 00:12:47.867856520 +0200
+@@ -14585,6 +14585,7 @@
+ 
+ 
+ BUILD_TIMESTAMP=`date -u +%Y-%m-%dT%H:%M+0000 2>/dev/null || date`
++BUILD_TIMESTAMP=1970-01-01T00:00+0000
+ 
+ 
+ cat >>confdefs.h <<_ACEOF
diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
index 7226acf0e579..fc12a330172c 100644
--- a/pkgs/os-specific/linux/busybox/default.nix
+++ b/pkgs/os-specific/linux/busybox/default.nix
@@ -45,6 +45,7 @@ stdenv.mkDerivation rec {
   };
 
   configurePhase = ''
+    export KCONFIG_NOTIMESTAMP=1
     make defconfig
     ${configParser}
     cat << EOF | parseconfig
