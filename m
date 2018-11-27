From: "eburimu" <urusan80@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fix reiserfsprogs cross compilation
Date: Tue, 27 Nov 2018 21:15:38 +0000
Message-ID: <51144.patch.e63020caf256@nixpkgs.nixlore.dev>
In-Reply-To: <51144@nixpkgs.nixlore.dev>
References: <51144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51144/commits/e63020caf2560b159c8fc5e9188c7ea23f527ec0
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/reiserfsprogs/ar-fix.patch | 10 ++++++++++
 pkgs/tools/filesystems/reiserfsprogs/default.nix  |  4 +++-
 2 files changed, 13 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/filesystems/reiserfsprogs/ar-fix.patch

diff --git a/pkgs/tools/filesystems/reiserfsprogs/ar-fix.patch b/pkgs/tools/filesystems/reiserfsprogs/ar-fix.patch
new file mode 100644
index 000000000000..e9bf76ee559b
--- /dev/null
+++ b/pkgs/tools/filesystems/reiserfsprogs/ar-fix.patch
@@ -0,0 +1,10 @@
+--- ./configure.ac.orig	2018-11-27 21:32:41.381756985 +0300
++++ ./configure.ac	2018-11-27 21:32:45.492820897 +0300
+@@ -21,6 +21,7 @@
+ AC_PROG_LN_S
+ AC_PROG_MAKE_SET
+ AC_PROG_RANLIB
++AM_PROG_AR
+ 
+ dnl Checks for libraries.
+ 
diff --git a/pkgs/tools/filesystems/reiserfsprogs/default.nix b/pkgs/tools/filesystems/reiserfsprogs/default.nix
index e23dd5f0bd14..49a2cae6d73c 100644
--- a/pkgs/tools/filesystems/reiserfsprogs/default.nix
+++ b/pkgs/tools/filesystems/reiserfsprogs/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, libuuid }:
+{ stdenv, fetchurl, libuuid, autoreconfHook }:
 
 let version = "3.6.24"; in
 stdenv.mkDerivation rec {
@@ -9,6 +9,8 @@ stdenv.mkDerivation rec {
     sha256 = "0q07df9wxxih8714a3mdp61h5n347l7j2a0l351acs3xapzgwi3y";
   };
 
+  patches = [ ./ar-fix.patch ];
+  nativeBuildInputs = [ autoreconfHook ];
   buildInputs = [ libuuid ];
 
   NIX_CFLAGS_COMPILE = "-std=gnu90";
