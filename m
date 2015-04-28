From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libffi: 3.0.13 -> 3.1.2
Date: Tue, 28 Apr 2015 10:16:15 +0000
Message-ID: <7609.patch.7404aa509bf4@nixpkgs.nixlore.dev>
In-Reply-To: <7609@nixpkgs.nixlore.dev>
References: <7609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7609/commits/7404aa509bf41b5a828a9c1c94ee7f54d7678cd1
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also
- Fetch sources from GitHub (ftp would just time out for me)
- Build info
- PaX emutramp patch no longer required (included upstream)
---
 pkgs/development/libraries/libffi/default.nix | 33 ++++++++---------
 .../libffi-3.0.13-emutramp_pax_proc.patch     | 37 -------------------
 2 files changed, 16 insertions(+), 54 deletions(-)
 delete mode 100644 pkgs/development/libraries/libffi/libffi-3.0.13-emutramp_pax_proc.patch

diff --git a/pkgs/development/libraries/libffi/default.nix b/pkgs/development/libraries/libffi/default.nix
index a1f6716009ee..cc48bc818bae 100644
--- a/pkgs/development/libraries/libffi/default.nix
+++ b/pkgs/development/libraries/libffi/default.nix
@@ -1,29 +1,29 @@
-{ fetchurl, stdenv, dejagnu }:
+{ stdenv, fetchurl, autoreconfHook, texinfo, dejagnu }:
+
+with stdenv.lib;
 
 stdenv.mkDerivation rec {
-  name = "libffi-3.0.13";
+  name = "libffi-${version}";
+  version = "3.2.1";
 
   src = fetchurl {
-    url = "ftp://sourceware.org/pub/libffi/${name}.tar.gz";
-    sha256 = "077ibkf84bvcd6rw1m6jb107br63i2pp301rkmsbgg6300adxp8x";
+    url = "https://github.com/atgreen/libffi/archive/v${version}.tar.gz";
+    sha256 = "08xyzr86i782ilcyk58qab28s0b43y0a7jcal6hywar6dzp8vl4n";
   };
 
-  patches = stdenv.lib.optional (stdenv.needsPax) ./libffi-3.0.13-emutramp_pax_proc.patch;
-
-  buildInputs = stdenv.lib.optional doCheck dejagnu;
+  buildInputs = [ autoreconfHook texinfo ] ++ optional doCheck dejagnu;
 
   configureFlags = [
-    "--with-gcc-arch=generic" # no detection of -march= or -mtune=
-  ] ++ stdenv.lib.optional (stdenv.needsPax) "--enable-pax_emutramp";
+    "--with-gcc-arch=generic"
+  ] ++ optional (stdenv.needsPax) "--enable-pax_emutramp";
 
   #doCheck = stdenv.isLinux; # until we solve dejagnu problems on darwin and expect on BSD
-  doCheck = false;
+  doCheck = false; # currently failing
 
-  dontStrip = stdenv ? cross; # Don't run the native `strip' when cross-compiling.
+  dontStrip = stdenv ? cross;
 
-  # Install headers in the right place.
   postInstall = ''
-    ln -s${if (stdenv.isFreeBSD || stdenv.isOpenBSD || stdenv.isDarwin) then "" else "r"}v "$out/lib/"libffi*/include "$out/include"
+    (cd "$out" && ln -s lib/libffi*/include .)
   '';
 
   meta = {
@@ -42,10 +42,9 @@ stdenv.mkDerivation rec {
       interface.  A layer must exist above libffi that handles type
       conversions for values passed between the two languages.
     '';
-    homepage = http://sourceware.org/libffi/;
-    # See http://github.com/atgreen/libffi/blob/master/LICENSE .
-    license = stdenv.lib.licenses.free;
+    homepage = https://sourceware.org/libffi/;
+    license = licenses.mit;
     maintainers = [ ];
-    platforms = stdenv.lib.platforms.all;
+    platforms = platforms.all;
   };
 }
diff --git a/pkgs/development/libraries/libffi/libffi-3.0.13-emutramp_pax_proc.patch b/pkgs/development/libraries/libffi/libffi-3.0.13-emutramp_pax_proc.patch
deleted file mode 100644
index c27bd9bf8893..000000000000
--- a/pkgs/development/libraries/libffi/libffi-3.0.13-emutramp_pax_proc.patch
+++ /dev/null
@@ -1,37 +0,0 @@
-2013-05-22  Magnus Granberg  <zorry@gentoo.org>
-
-	#457194
-	* src/closuer.c (emutramp_enabled_check): Check with /proc.
-
---- a/src/closures.c	2013-03-17 23:27:11.000000000 +0100
-+++ b/src/closures.c	2013-04-29 23:26:02.279022022 +0200
-@@ -181,10 +181,26 @@ static int emutramp_enabled = -1;
- static int
- emutramp_enabled_check (void)
- {
--  if (getenv ("FFI_DISABLE_EMUTRAMP") == NULL)
--    return 1;
--  else
-+  char *buf = NULL;
-+  size_t len = 0;
-+  FILE *f;
-+  int ret;
-+  f = fopen ("/proc/self/status", "r");
-+  if (f == NULL)
-     return 0;
-+  ret = 0;
-+
-+  while (getline (&buf, &len, f) != -1)
-+    if (!strncmp (buf, "PaX:", 4))
-+      {
-+        char emutramp;
-+        if (sscanf (buf, "%*s %*c%c", &emutramp) == 1)
-+          ret = (emutramp == 'E');
-+        break;
-+      }
-+  free (buf);
-+  fclose (f);
-+  return ret;
- }
- 
- #define is_emutramp_enabled() (emutramp_enabled >= 0 ? emutramp_enabled \
