From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] enlightenment.enlightenment: add dependency on bc
Date: Wed, 18 Sep 2019 14:49:33 +0000
Message-ID: <69026.patch.cfc7a32966dc@nixpkgs.nixlore.dev>
In-Reply-To: <69026@nixpkgs.nixlore.dev>
References: <69026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69026/commits/cfc7a32966dc6cabd925fdc84d082cfc9067b576
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/enlightenment/enlightenment.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/enlightenment/enlightenment.nix b/pkgs/desktops/enlightenment/enlightenment.nix
index 5b80a161d0c8..a5724385e41b 100644
--- a/pkgs/desktops/enlightenment/enlightenment.nix
+++ b/pkgs/desktops/enlightenment/enlightenment.nix
@@ -1,6 +1,7 @@
-{ stdenv, fetchurl, meson, ninja, pkgconfig, gettext, alsaLib, bzip2,
-  efl, gdbm, libXdmcp, libXrandr, libcap, libffi, libpthreadstubs,
-  libxcb, luajit, mesa, pam, pcre, xcbutilkeysyms, xkeyboard_config,
+{ stdenv, fetchurl, meson, ninja, pkgconfig, gettext, alsaLib, bc,
+  bzip2, efl, gdbm, libXdmcp, libXrandr, libcap, libffi,
+  libpthreadstubs, libxcb, luajit, mesa, pam, pcre, xcbutilkeysyms,
+  xkeyboard_config,
 
   bluetoothSupport ? true, bluez5,
   pulseSupport ? !stdenv.isDarwin, libpulseaudio,
@@ -24,6 +25,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     alsaLib
+    bc  # for the Everything module calculator mode
     bzip2
     efl
     gdbm
@@ -67,6 +69,9 @@ stdenv.mkDerivation rec {
 
     substituteInPlace src/bin/e_import_config_dialog.c \
       --replace "e_prefix_bin_get()" "\"${efl}/bin\""
+
+    substituteInPlace src/modules/everything/evry_plug_calc.c \
+      --replace "ecore_exe_pipe_run(\"bc -l\"" "ecore_exe_pipe_run(\"${bc}/bin/bc -l\""
   '';
 
   mesonFlags = [ "-Dsystemdunitdir=lib/systemd/user" ];
