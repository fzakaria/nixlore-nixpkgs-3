From: "Danie Roux" <danie@danieroux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] coreutils: Make it build on OSX 10.0.8
Date: Sat, 07 Sep 2013 14:46:14 +0000
Message-ID: <939.patch.3aac8dd2ff9b@nixpkgs.nixlore.dev>
In-Reply-To: <939@nixpkgs.nixlore.dev>
References: <939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/939/commits/3aac8dd2ff9bd642da97dbade79466b9edd7503f
X-GitHub-Login: danieroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Take patch from: https://lists.gnu.org/archive/html/bug-coreutils/2013-01/msg00119.html
---
 pkgs/tools/misc/coreutils/8.19.nix      |  2 ++
 pkgs/tools/misc/coreutils/stpncpy.patch | 11 +++++++++++
 2 files changed, 13 insertions(+)
 create mode 100644 pkgs/tools/misc/coreutils/stpncpy.patch

diff --git a/pkgs/tools/misc/coreutils/8.19.nix b/pkgs/tools/misc/coreutils/8.19.nix
index 23db167f3070..59602e69d1d6 100644
--- a/pkgs/tools/misc/coreutils/8.19.nix
+++ b/pkgs/tools/misc/coreutils/8.19.nix
@@ -14,6 +14,8 @@ stdenv.mkDerivation rec {
     sha256 = "1rx9x3fp848w4nny7irdkcpkan9fcx24d99v5dkwgkyq7wc76f5d";
   };
 
+  patches = [ ./stpncpy.patch ];
+
   nativeBuildInputs = [ perl ];
   buildInputs = [ gmp ]
     ++ stdenv.lib.optional aclSupport acl
diff --git a/pkgs/tools/misc/coreutils/stpncpy.patch b/pkgs/tools/misc/coreutils/stpncpy.patch
new file mode 100644
index 000000000000..d4a0e0ee0e1a
--- /dev/null
+++ b/pkgs/tools/misc/coreutils/stpncpy.patch
@@ -0,0 +1,11 @@
+--- coreutils-8.19/lib/stpncpy.c.orig	2013-09-02 18:20:00.000000000 +0200
++++ coreutils-8.19/lib/stpncpy.c	2013-09-02 18:20:31.000000000 +0200
+@@ -31,7 +31,7 @@
+ /* Copy no more than N bytes of SRC to DST, returning a pointer past the
+    last non-NUL byte written into DST.  */
+ char *
+-__stpncpy (char *dest, const char *src, size_t n)
++(__stpncpy) (char *dest, const char *src, size_t n)
+ {
+   char c;
+   char *s = dest;
