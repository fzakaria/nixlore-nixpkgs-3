From: "Florian Paul Schmidt" <mista.tapas@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] alsa-tools: building envy24control
Date: Fri, 25 Sep 2015 10:28:55 +0000
Message-ID: <10053.patch.87b1ec57a6a1@nixpkgs.nixlore.dev>
In-Reply-To: <10053@nixpkgs.nixlore.dev>
References: <10053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10053/commits/87b1ec57a6a1eda00024d64a86c01b3dd85e596b
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/alsa-tools/default.nix | 49 +++++++++++++++++--
 1 file changed, 45 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/alsa-tools/default.nix b/pkgs/os-specific/linux/alsa-tools/default.nix
index 5d576126f909..ce3f92ccf2c6 100644
--- a/pkgs/os-specific/linux/alsa-tools/default.nix
+++ b/pkgs/os-specific/linux/alsa-tools/default.nix
@@ -1,4 +1,4 @@
-{stdenv, fetchurl, alsaLib, gettext, ncurses, libsamplerate}:
+{stdenv, fetchurl, alsaLib, gettext, ncurses, libsamplerate, gnumake, pkgconfig, gtk}:
 
 stdenv.mkDerivation rec {
   name = "alsa-tools-${version}";
@@ -9,10 +9,51 @@ stdenv.mkDerivation rec {
       "ftp://ftp.alsa-project.org/pub/tools/${name}.tar.bz2"
       "http://alsa.cybermirror.org/tools/${name}.tar.bz2"
     ];
-    sha256 = "16ryhgbapp4pxyvsjc258mcj14wk7x3xs6g9bpnkqj0l7s7haq2i";
+    sha256 = "1lgvyb81md25s9ciswpdsbibmx9s030kvyylf0673w3kbamz1awl";
   };
 
-  buildInputs = [ gettext alsaLib ncurses libsamplerate ];
+  phases = "unpackPhase configurePhase buildPhase fixupPhase installPhase";
+
+  buildInputs = [ gettext alsaLib ncurses libsamplerate gnumake pkgconfig gtk ];
+
+  configurePhase = ''
+    cd envy24control; ./configure --prefix="$out"; cd -
+  '';
+
+  buildPhase = ''
+    cd envy24control; make; cd -
+  '';
+
+  installPhase = ''
+    cd envy24control; make install; cd -
+  '';
+
+  
+  # patchPhase = "patchShebangs";
+  patchPhase = ''
+    patchShebangs gitcompile 
+    patchShebangs hdajackretask/gitcompile 
+    patchShebangs echomixer/gitcompile 
+    patchShebangs hwmixvolume/gitcompile 
+    patchShebangs usx2yloader/gitcompile 
+    patchShebangs sb16_csp/gitcompile 
+    patchShebangs pcxhrloader/gitcompile 
+    patchShebangs as10k1/gitcompile 
+    patchShebangs hdspconf/gitcompile 
+    patchShebangs sscape_ctl/gitcompile 
+    patchShebangs hdsploader/gitcompile 
+    patchShebangs rmedigicontrol/gitcompile 
+    patchShebangs vxloader/gitcompile 
+    patchShebangs us428control/gitcompile 
+    patchShebangs mixartloader/gitcompile 
+    patchShebangs hdspmixer/gitcompile 
+    patchShebangs seq/sbiload/gitcompile 
+    patchShebangs seq/gitcompile 
+    patchShebangs gitcompile qlo10k1/gitcompile 
+    patchShebangs ld10k1/gitcompile 
+    patchShebangs hda-verb/gitcompile 
+    patchShebangs envy24control/gitcompile
+  '';
 
   # configureFlags = "--disable-xmlto --with-udev-rules-dir=$(out)/lib/udev/rules.d";
 
@@ -28,6 +69,6 @@ stdenv.mkDerivation rec {
     '';
 
     platforms = stdenv.lib.platforms.linux;
-    maintainers = [ stdenv.lib.maintainers.AndersonTorres ];
+    maintainers = [ "Florian Paul Schmidt <mista.tapas@gmx.net>" ];
   };
 }
