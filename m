From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] masterpdfeditor: 4.2.70 -> 4.3.61
Date: Mon, 31 Jul 2017 06:54:31 +0000
Message-ID: <27790.patch.fbf11263df67@nixpkgs.nixlore.dev>
In-Reply-To: <27790@nixpkgs.nixlore.dev>
References: <27790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27790/commits/fbf11263df6713ad4ca8ed76c948bd6afb5ce9ad
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also add flokli as maintainer
---
 pkgs/applications/misc/masterpdfeditor/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/masterpdfeditor/default.nix b/pkgs/applications/misc/masterpdfeditor/default.nix
index 9eb2cea0895d..12541e35655f 100644
--- a/pkgs/applications/misc/masterpdfeditor/default.nix
+++ b/pkgs/applications/misc/masterpdfeditor/default.nix
@@ -1,12 +1,12 @@
 { stdenv, fetchurl, glibc, sane-backends, qtbase, qtsvg, libXext, libX11, libXdmcp, libXau, libxcb }:
   let
-    version = "4.2.70";
+    version = "4.3.61";
   in
     stdenv.mkDerivation {
       name = "masterpdfeditor-${version}";
       src = fetchurl {
         url = "http://get.code-industry.net/public/master-pdf-editor-${version}_qt5.amd64.tar.gz";
-        sha256 = "0vl5gc1fzsmzl56vd9g3av48557if8a04vhhl5yna8by26h6xz0c";
+        sha256 = "1g6mx8nch6ypf78h6xsb673wim19wn5ni5840armzg0pvi3sfknm";
       };
       libPath = stdenv.lib.makeLibraryPath [
         stdenv.cc.cc
@@ -34,10 +34,10 @@
                  $out/bin/masterpdfeditor4
       '';
       meta = with stdenv.lib; {
-        description = "PDF Editor";
+        description = "Master PDF Editor";
         homepage = "https://code-industry.net/free-pdf-editor/";
         license = licenses.unfreeRedistributable;
         platforms = platforms.linux;
-        maintainers = maintainers.cmcdragonkai;
+        maintainers = with maintainers; [ cmcdragonkai flokli ];
       };
     }
