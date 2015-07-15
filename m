From: "Thomas Strobel" <ts468@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffpdf: fix icon
Date: Wed, 15 Jul 2015 08:21:50 +0000
Message-ID: <8828.patch.6f9cc87bf5a0@nixpkgs.nixlore.dev>
In-Reply-To: <8828@nixpkgs.nixlore.dev>
References: <8828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8828/commits/6f9cc87bf5a089b35080b3a8e8c6e662bfeb04b5
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/diffpdf/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/diffpdf/default.nix b/pkgs/applications/misc/diffpdf/default.nix
index 88952f5eb761..aefa4f755b8e 100644
--- a/pkgs/applications/misc/diffpdf/default.nix
+++ b/pkgs/applications/misc/diffpdf/default.nix
@@ -26,16 +26,18 @@ stdenv.mkDerivation rec {
     install -Dpm755 -D diffpdf $out/bin/diffpdf
     install -Dpm644 -D diffpdf.1 $out/share/man/man1/diffpdf.1
 
-    install -dpm755 $out/share/doc/${name} $out/share/licenses/${name} $out/share/pixmaps $out/share/applications
+    install -dpm755 $out/share/doc/${name} $out/share/licenses/${name} $out/share/icons $out/share/pixmaps $out/share/applications
     install -Dpm644 CHANGES README help.html $out/share/doc/${name}/
     install -Dpm644 gpl-2.0.txt $out/share/licenses/${name}/
-    install -Dpm644 images/icon.png $out/share/pixmaps/${name}.png
+    install -Dpm644 images/icon.png $out/share/icons/diffpdf.png
+    install -Dpm644 images/icon.png $out/share/pixmaps/diffpdf.png
 
     cat > $out/share/applications/diffpdf.desktop <<EOF
     [Desktop Entry]
     Type=Application
     Version=1.0
     Name=diffpdf
+    Icon=diffpdf
     Comment=PDF diffing tool
     Exec=$out/bin/diffpdf
     Terminal=false
