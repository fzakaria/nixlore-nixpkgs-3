From: "eburimu" <urusan80@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix: reiserfsprogs cross compilation #2, fix patch levl
Date: Tue, 27 Nov 2018 21:15:39 +0000
Message-ID: <51144.patch.e258c77fc27f@nixpkgs.nixlore.dev>
In-Reply-To: <51144@nixpkgs.nixlore.dev>
References: <51144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51144/commits/e258c77fc27fe3950e372f9d96d7023552ff4a37
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/reiserfsprogs/ar-fix.patch      | 10 ----------
 pkgs/tools/filesystems/reiserfsprogs/default.nix       |  2 +-
 .../reiserfsprogs/reiserfsprogs-ar-fix.patch           | 10 ++++++++++
 3 files changed, 11 insertions(+), 11 deletions(-)
 delete mode 100644 pkgs/tools/filesystems/reiserfsprogs/ar-fix.patch
 create mode 100644 pkgs/tools/filesystems/reiserfsprogs/reiserfsprogs-ar-fix.patch

diff --git a/pkgs/tools/filesystems/reiserfsprogs/ar-fix.patch b/pkgs/tools/filesystems/reiserfsprogs/ar-fix.patch
deleted file mode 100644
index e9bf76ee559b..000000000000
--- a/pkgs/tools/filesystems/reiserfsprogs/ar-fix.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- ./configure.ac.orig	2018-11-27 21:32:41.381756985 +0300
-+++ ./configure.ac	2018-11-27 21:32:45.492820897 +0300
-@@ -21,6 +21,7 @@
- AC_PROG_LN_S
- AC_PROG_MAKE_SET
- AC_PROG_RANLIB
-+AM_PROG_AR
- 
- dnl Checks for libraries.
- 
diff --git a/pkgs/tools/filesystems/reiserfsprogs/default.nix b/pkgs/tools/filesystems/reiserfsprogs/default.nix
index 49a2cae6d73c..345974bed58d 100644
--- a/pkgs/tools/filesystems/reiserfsprogs/default.nix
+++ b/pkgs/tools/filesystems/reiserfsprogs/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "0q07df9wxxih8714a3mdp61h5n347l7j2a0l351acs3xapzgwi3y";
   };
 
-  patches = [ ./ar-fix.patch ];
+  patches = [ ./reiserfsprogs-ar-fix.patch ];
   nativeBuildInputs = [ autoreconfHook ];
   buildInputs = [ libuuid ];
 
diff --git a/pkgs/tools/filesystems/reiserfsprogs/reiserfsprogs-ar-fix.patch b/pkgs/tools/filesystems/reiserfsprogs/reiserfsprogs-ar-fix.patch
new file mode 100644
index 000000000000..356782a3d984
--- /dev/null
+++ b/pkgs/tools/filesystems/reiserfsprogs/reiserfsprogs-ar-fix.patch
@@ -0,0 +1,10 @@
+--- reiserfsprogs-3.6.24/configure.ac.orig	2018-11-29 17:16:52.313624894 +0300
++++ reiserfsprogs-3.6.24/configure.ac	2018-11-29 17:16:54.480669132 +0300
+@@ -21,6 +21,7 @@
+ AC_PROG_LN_S
+ AC_PROG_MAKE_SET
+ AC_PROG_RANLIB
++AM_PROG_AR
+ 
+ dnl Checks for libraries.
+ 
