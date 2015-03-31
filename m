From: "Pavan Rikhi" <pavan.rikhi+agit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pencil: v2.0.5 -> v2.0.8
Date: Tue, 31 Mar 2015 03:01:38 +0000
Message-ID: <7097.patch.f67ce9160d6e@nixpkgs.nixlore.dev>
In-Reply-To: <7097@nixpkgs.nixlore.dev>
References: <7097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7097/commits/f67ce9160d6ed42b3860a70d52be303b03f881e4
X-GitHub-Login: prikhi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch to actively developed fork.
---
 pkgs/applications/graphics/pencil/default.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/graphics/pencil/default.nix b/pkgs/applications/graphics/pencil/default.nix
index 737baf375d1a..c9f1fc913287 100644
--- a/pkgs/applications/graphics/pencil/default.nix
+++ b/pkgs/applications/graphics/pencil/default.nix
@@ -1,33 +1,32 @@
 { stdenv, fetchurl, xulrunner }:
 
 stdenv.mkDerivation rec {
-  name = "pencil-2.0.5";
+  version = "2.0.8";
+  name = "pencil-${version}";
 
   src = fetchurl {
-    url = "http://evoluspencil.googlecode.com/files/${name}.tar.gz";
-    sha256 = "0rn5nb08p8wph5s5gajkil6y06zgrm86p4gnjdgv76czx1fqazm0";
+    url = "https://github.com/prikhi/pencil/releases/download/v${version}/Pencil-${version}-linux-pkg.tar.gz";
+    sha256 = "3426d0222b213649e448b06384556718c833667394f442682ff66da3cda1b881";
   };
 
-  # Pre-built package
-  buildPhase = "true";
+  buildPhase = "";
 
   installPhase = ''
     mkdir -p "$out"
     cp -r usr/* "$out"
-    cp COPYING "$out/share/pencil"
     sed -e "s|/usr/bin/xulrunner|${xulrunner}/bin/xulrunner|" \
-        -e "s|/usr/share/pencil|$out/share/pencil|" \
+        -e "s|/usr/share/evolus-pencil|$out/share/evolus-pencil|" \
         -i "$out/bin/pencil"
     sed -e "s|/usr/bin/pencil|$out/bin/pencil|" \
-        -e "s|Icon=.*|Icon=$out/share/pencil/skin/classic/icon.svg|" \
+        -e "s|Icon=.*|Icon=$out/share/evolus-pencil/skin/classic/icon.svg|" \
         -i "$out/share/applications/pencil.desktop"
   '';
 
   meta = with stdenv.lib; {
     description = "GUI prototyping/mockup tool";
-    homepage = http://pencil.evolus.vn/;
+    homepage = http://github.com/prikhi/pencil;
     license = licenses.gpl2; # Commercial license is also available
-    maintainers = [ maintainers.bjornfor ];
+    maintainers = with maintainers; [ bjornfor prikhi ];
     platforms = platforms.linux;
   };
 }
