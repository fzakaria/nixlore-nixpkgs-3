From: "Svein Ove Aas" <sveina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] adom: Replace adom-noteye 1.2.0 with vanilla adom 3.3.3
Date: Tue, 14 May 2019 13:36:31 +0000
Message-ID: <61491.patch.f7ac61f75c8c@nixpkgs.nixlore.dev>
In-Reply-To: <61491@nixpkgs.nixlore.dev>
References: <61491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61491/commits/f7ac61f75c8cb6db02bbac5e81580ae9e81ee47f
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old adom-noteye download site was shut down sometime last year, and I couldn't find a replacement.

This PR entirely replaces the adom derivation with one wrapping vanilla adom, from the official site. In case adom-noteye is still wanted (and can be found), I suggest it should be a separate derivation.
---
 pkgs/games/adom/default.nix | 57 +++++++++++--------------------------
 1 file changed, 16 insertions(+), 41 deletions(-)

diff --git a/pkgs/games/adom/default.nix b/pkgs/games/adom/default.nix
index 9766e58c15ae..80d3ec1f533e 100644
--- a/pkgs/games/adom/default.nix
+++ b/pkgs/games/adom/default.nix
@@ -1,59 +1,34 @@
-{ stdenv, fetchurl, patchelf, zlib, libmad, libpng12, libcaca, libGLU_combined, alsaLib, libpulseaudio
-, xorg }:
+{ stdenv, fetchurl, autoPatchelfHook
+, ncurses5
+}:
 
-let
-
-  inherit (xorg) libXext libX11;
-
-  lpath = "${stdenv.cc.cc.lib}/lib64:" + stdenv.lib.makeLibraryPath [
-      zlib libmad libpng12 libcaca libXext libX11 libGLU_combined alsaLib libpulseaudio];
-
-in
 stdenv.mkDerivation rec {
-  name = "adom-${version}-noteye";
-  version = "1.2.0_pre23";
+  name = "adom-${version}";
+  version = "3.3.3";
 
   src = fetchurl {
-    url = "http://ancardia.uk.to/download/adom_noteye_linux_ubuntu_64_${version}.tar.gz";
-    sha256 = "0sbn0csaqb9cqi0z5fdwvnymkf84g64csg0s9mm6fzh0sm2mi0hz";
+    url = "https://www.adom.de/home/download/current/adom_linux_ubuntu_64_${version}.tar.gz";
+    sha256 = "493ef76594c1f6a7f38dcf32a76cd107fb71dd12bf917c18fdeaebcac1a353b1";
   };
 
-  buildCommand = ''
-    . $stdenv/setup
-
-    unpackPhase
-
-    mkdir -pv $out
-    cp -r -t $out adom/*
-
-    chmod u+w $out/lib
-    for l in $out/lib/*so* ; do
-      chmod u+w $l
-      ${patchelf}/bin/patchelf \
-        --set-rpath "$out/lib:${lpath}" \
-        $l
-    done
+  nativeBuildInputs = [ autoPatchelfHook ];
 
-    ${patchelf}/bin/patchelf \
-      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-      --set-rpath "$out/lib:${lpath}" \
-      $out/adom
+  buildInputs = [ ncurses5 ];
 
-    mkdir $out/bin
-    cat >$out/bin/adom <<EOF
-    #! ${stdenv.shell}
-    (cd $out; exec $out/adom ; )
-    EOF
-    chmod +x $out/bin/adom
+  installPhase = ''
+    mkdir -p $out/bin $out/share
+    cp -a adom $out/bin
+    cp -a docs licenses $out/share
   '';
 
   meta = with stdenv.lib; {
     description = "A rogue-like game with nice graphical interface";
     homepage = http://adom.de/;
     license = licenses.unfreeRedistributable;
-    maintainers = [maintainers.smironov];
+    maintainers = [maintainers.Baughn];
 
-    # Please, notify me (smironov) if you need the x86 version
+    # Please, notify me (Baughn) if you need the x86 version
     platforms = ["x86_64-linux"];
   };
 }
+-------
