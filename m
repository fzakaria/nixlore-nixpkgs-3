From: "Ji-Haeng Huh" <jhhuh.note@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] eflite: correct buf-overflow patch, optional debug flag, and another patch for 'format-security' error
Date: Wed, 01 Mar 2017 15:29:23 +0000
Message-ID: <23336.patch.ca13ef6826ce@nixpkgs.nixlore.dev>
In-Reply-To: <23336@nixpkgs.nixlore.dev>
References: <23336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23336/commits/ca13ef6826cecf2b871468beb9f53e175aa87380
X-GitHub-Login: jhhuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/eflite/buf-overflow |  2 +-
 pkgs/applications/audio/eflite/default.nix  |  5 +++--
 pkgs/applications/audio/eflite/format.patch | 11 +++++++++++
 3 files changed, 15 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/applications/audio/eflite/format.patch

diff --git a/pkgs/applications/audio/eflite/buf-overflow b/pkgs/applications/audio/eflite/buf-overflow
index 8a4e764e81fe..8873aa77b0e6 100644
--- a/pkgs/applications/audio/eflite/buf-overflow
+++ b/pkgs/applications/audio/eflite/buf-overflow
@@ -16,7 +16,7 @@ Fix buffer overflow
  
    if ((flags & 0xffff) > DEBUG) return;
 -  sprintf(logname, "%s/es.log", getenv("HOME"));
-+  sprintf(logname, sizeof(logname), "%s/es.log", getenv("HOME"));
++  snprintf(logname, sizeof(logname), "%s/es.log", getenv("HOME"));
    va_start(arg, text);
    vsnprintf(buf, 200, text, arg);
    va_end(arg);
diff --git a/pkgs/applications/audio/eflite/default.nix b/pkgs/applications/audio/eflite/default.nix
index ddaa707022d0..80c6901efa1b 100644
--- a/pkgs/applications/audio/eflite/default.nix
+++ b/pkgs/applications/audio/eflite/default.nix
@@ -1,4 +1,4 @@
-{stdenv,fetchurl,flite,alsaLib}:
+{stdenv,fetchurl,flite,alsaLib,debug ? false}:
 
 stdenv.mkDerivation rec {
   name = "eflite-${version}";
@@ -13,8 +13,9 @@ stdenv.mkDerivation rec {
     ./buf-overflow
     ./cvs-update
     ./link
+    ./format.patch
   ]; # Patches are taken from debian.
-
+  CFLAGS = stdenv.lib.optionalString debug " -DDEBUG=2";
   meta = {
     homepage = http://eflite.sourceforge.net;
     description = "EFlite is a speech server for screen readers";
diff --git a/pkgs/applications/audio/eflite/format.patch b/pkgs/applications/audio/eflite/format.patch
new file mode 100644
index 000000000000..e8420d8741cd
--- /dev/null
+++ b/pkgs/applications/audio/eflite/format.patch
@@ -0,0 +1,11 @@
+--- eflite-0.4.1.orig/es.c	2017-03-02 14:38:36.009731423 +0100
++++ eflite-0.4.1/es.c	2017-03-02 14:39:06.285894934 +0100
+@@ -449,7 +449,7 @@
+   fclose(fp);
+   if (flags & LOG_STDERR)
+   {
+-    fprintf(stderr, buf);
++    fputs(buf, stderr);
+     fprintf(stderr, "\n");
+   }
+ #endif
