From: "Danie Roux" <danie@danieroux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gettext: Make it build on OSX
Date: Mon, 02 Sep 2013 17:00:33 +0000
Message-ID: <902.patch.e371dc097490@nixpkgs.nixlore.dev>
In-Reply-To: <902@nixpkgs.nixlore.dev>
References: <902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/902/commits/e371dc097490f4eb7a9e92ba42c723daf2ced7b0
X-GitHub-Login: danieroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same story as for coreutils: https://lists.gnu.org/archive/html/bug-coreutils/2013-01/msg00119.html
---
 pkgs/development/libraries/gettext/default.nix   |  2 +-
 pkgs/development/libraries/gettext/stpncpy.patch | 11 +++++++++++
 2 files changed, 12 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/gettext/stpncpy.patch

diff --git a/pkgs/development/libraries/gettext/default.nix b/pkgs/development/libraries/gettext/default.nix
index 5468c9f2336d..0ec1e75f8ec4 100644
--- a/pkgs/development/libraries/gettext/default.nix
+++ b/pkgs/development/libraries/gettext/default.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation (rec {
     sha256 = "1sa3ch12qxa4h3ya6hkz119yclcccmincl9j20dhrdx5mykp3b4k";
   };
 
-  patches = [ ./no-gets.patch ];
+  patches = [ ./no-gets.patch ./stpncpy.patch ];
 
   configureFlags = [ "--disable-csharp" ]
      ++ (stdenv.lib.optionals stdenv.isCygwin
diff --git a/pkgs/development/libraries/gettext/stpncpy.patch b/pkgs/development/libraries/gettext/stpncpy.patch
new file mode 100644
index 000000000000..781b3014e9a5
--- /dev/null
+++ b/pkgs/development/libraries/gettext/stpncpy.patch
@@ -0,0 +1,11 @@
+--- gettext-0.18.1.1/gettext-tools/gnulib-lib/stpncpy.c.orig	2013-09-03 22:40:19.000000000 +0200
++++ gettext-0.18.1.1/gettext-tools/gnulib-lib/stpncpy.c	2013-09-03 22:40:50.000000000 +0200
+@@ -31,7 +31,7 @@
+ /* Copy no more than N bytes of SRC to DST, returning a pointer past the
+    last non-NUL byte written into DST.  */
+ char *
+-__stpncpy (char *dest, const char *src, size_t n)
++(__stpncpy) (char *dest, const char *src, size_t n)
+ {
+   char c;
+   char *s = dest;
