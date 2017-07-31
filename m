From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] masterpdfeditor: add .desktop file and LICENSE
Date: Mon, 31 Jul 2017 06:54:32 +0000
Message-ID: <27790.patch.8162e580f5ec@nixpkgs.nixlore.dev>
In-Reply-To: <27790@nixpkgs.nixlore.dev>
References: <27790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27790/commits/8162e580f5ec8897729e0e6a6199dd90b3c01895
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/masterpdfeditor/default.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/masterpdfeditor/default.nix b/pkgs/applications/misc/masterpdfeditor/default.nix
index 12541e35655f..2d2fd2c7bed7 100644
--- a/pkgs/applications/misc/masterpdfeditor/default.nix
+++ b/pkgs/applications/misc/masterpdfeditor/default.nix
@@ -22,13 +22,23 @@
       ];
       dontStrip = true;
       installPhase = ''
-        mkdir -pv $out/bin
+        mkdir -p $out/bin $out/share/applications $out/share/pixmaps
+
+        substituteInPlace masterpdfeditor4.desktop \
+          --replace 'Exec=/opt/master-pdf-editor-4' "Exec=$out/bin" \
+          --replace 'Path=/opt/master-pdf-editor-4' "Path=$out/bin" \
+          --replace 'Icon=/opt/master-pdf-editor-4' "Icon=$out/share/pixmaps"
+
         cp -v masterpdfeditor4 $out/bin/masterpdfeditor4
-        cp -v masterpdfeditor4.png $out/bin/masterpdfeditor4.png
+        cp -v masterpdfeditor4.png $out/share/pixmaps/
+        cp -v masterpdfeditor4.desktop $out/share/applications
+
         cp -v -r stamps $out/bin/stamps
         cp -v -r templates $out/bin/templates
         cp -v -r lang $out/bin/lang
         cp -v -r fonts $out/bin/fonts
+        install -D license.txt $out/share/$name/LICENSE
+
         patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
                  --set-rpath $libPath \
                  $out/bin/masterpdfeditor4
