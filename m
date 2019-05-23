From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/80] Add no-ac-memcmp patch
Date: Thu, 23 May 2019 20:55:11 +0000
Message-ID: <61972.patch.6e745d054cb0@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/6e745d054cb01b32575b9b791ebdc508f5fddb60
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/fcron/no-ac-memcmp.patch | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)
 create mode 100644 pkgs/tools/system/fcron/no-ac-memcmp.patch

diff --git a/pkgs/tools/system/fcron/no-ac-memcmp.patch b/pkgs/tools/system/fcron/no-ac-memcmp.patch
new file mode 100644
index 000000000000..4b062c4d6176
--- /dev/null
+++ b/pkgs/tools/system/fcron/no-ac-memcmp.patch
@@ -0,0 +1,16 @@
+diff -u ../fcron-3.3.0.orig/configure.in ./configure.in
+--- ../fcron-3.3.0.orig/configure.in	2019-01-05 21:24:05.463395749 -0800
++++ ./configure.in	2019-01-05 21:24:14.771544523 -0800
+@@ -81,7 +81,6 @@
+ 
+ dnl Checks for library functions.
+ AC_PROG_GCC_TRADITIONAL
+-AC_FUNC_MEMCMP
+ AC_TYPE_SIGNAL
+ AC_FUNC_STRFTIME
+ AC_FUNC_WAIT3
+Common subdirectories: ../fcron-3.3.0.orig/debian and ./debian
+Common subdirectories: ../fcron-3.3.0.orig/doc and ./doc
+Common subdirectories: ../fcron-3.3.0.orig/files and ./files
+Common subdirectories: ../fcron-3.3.0.orig/m4 and ./m4
+Common subdirectories: ../fcron-3.3.0.orig/script and ./script
