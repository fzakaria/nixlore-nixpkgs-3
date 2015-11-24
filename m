From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/43] vncrec: reimplement using mkDerivation
Date: Tue, 24 Nov 2015 14:07:05 +0000
Message-ID: <11248.patch.f40e36d213a8@nixpkgs.nixlore.dev>
In-Reply-To: <11248@nixpkgs.nixlore.dev>
References: <11248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11248/commits/f40e36d213a813420735701e10b723ae1e3e4ab7
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/video/vncrec/default.nix | 42 ++++++++++-------------------
 pkgs/top-level/all-packages.nix     |  6 ++++-
 2 files changed, 19 insertions(+), 29 deletions(-)

diff --git a/pkgs/tools/video/vncrec/default.nix b/pkgs/tools/video/vncrec/default.nix
index e37d1c6f11ff..4654d5902cb0 100644
--- a/pkgs/tools/video/vncrec/default.nix
+++ b/pkgs/tools/video/vncrec/default.nix
@@ -1,42 +1,28 @@
-a @ {imake, libX11, xproto, gccmakedep, libXt
-, libXmu, libXaw, libXext, xextproto, libSM, libICE, libXpm
-, libXp, ...} :
-let
-  fetchurl = a.fetchurl;
+{ stdenv, fetchurl, libX11, xproto, imake, gccmakedep, libXt, libXmu
+, libXaw, libXext, xextproto, libSM, libICE, libXpm, libXp
+}:
+
+stdenv.mkDerivation rec {
+  name = "vncrec-0.2"; # version taken from Arch AUR
 
-  buildInputs = with a; [
-    libX11 xproto imake gccmakedep libXt libXmu libXaw
-    libXext xextproto libSM libICE libXpm libXp
-  ];
-in
-rec {
   src = fetchurl {
     url = "http://ronja.twibright.com/utils/vncrec-twibright.tgz";
     sha256 = "1yp6r55fqpdhc8cgrgh9i0mzxmkls16pgf8vfcpng1axr7cigyhc";
   };
 
-  inherit buildInputs;
-  makeFlags = [
-    "World"
-    ];
-  installFlags=[
-    "BINDIR=/bin/"
-    "MANDIR=/share/man/man1"
-    "DESTDIR=$out"
-    "install.man"
-    ];
+  buildInputs = [
+    libX11 xproto imake gccmakedep libXt libXmu libXaw
+    libXext xextproto libSM libICE libXpm libXp
+  ];
 
-  phaseNames = ["doXMKMF" "doMakeInstall"];
+  buildPhase = ''xmkmf && make World'';
 
-  doXMKMF = a.fullDepEntry (''
-    xmkmf
-  '') ["doUnpack" "minInit" "addInputs"];
+  installPhase = ''
+    make DESTDIR=$out BINDIR=/bin MANDIR=/share/man/man1 install install.man
+  '';
 
-  name = "vncrec-0.2"; # version taken from Arch AUR
   meta = {
     description = "VNC recorder";
     homepage = http://ronja.twibright.com/utils/vncrec/;
-    maintainers = [
-    ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 587836edd1ca..337959e3141c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3342,7 +3342,11 @@ let
 
   vnc2flv = callPackage ../tools/video/vnc2flv {};
 
-  vncrec = builderDefsPackage (callPackage ../tools/video/vncrec) {};
+  vncrec = callPackage ../tools/video/vncrec {
+    inherit (xlibs) imake libX11 xproto gccmakedep libXt
+      libXmu libXaw libXext xextproto libSM libICE libXpm
+      libXp;
+  };
 
   vobcopy = callPackage ../tools/cd-dvd/vobcopy { };
 
