From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] zbar: switch to GTK 3
Date: Mon, 09 Sep 2019 23:20:18 +0000
Message-ID: <68389.patch.021faed5bae0@nixpkgs.nixlore.dev>
In-Reply-To: <68389@nixpkgs.nixlore.dev>
References: <68389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68389/commits/021faed5bae0fc63990167174c619580bec59950
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/zbar/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/graphics/zbar/default.nix b/pkgs/tools/graphics/zbar/default.nix
index 3574e2697c6c..c3a1d63f9116 100644
--- a/pkgs/tools/graphics/zbar/default.nix
+++ b/pkgs/tools/graphics/zbar/default.nix
@@ -7,7 +7,7 @@
 , libX11
 , libv4l
 , qt5
-, gtk2
+, gtk3
 , xmlto
 , docbook_xsl
 , autoreconfHook
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
     dbus
   ] ++ lib.optionals enableVideo [
     libv4l
-    gtk2
+    gtk3
     qt5.qtbase
     qt5.qtx11extras
   ];
@@ -56,15 +56,19 @@ stdenv.mkDerivation rec {
     "--with-dbusconfdir=${placeholder "out"}/etc"
   ] else [
     "--without-dbus"
-  ]) ++ lib.optionals (!enableVideo) [
+  ]) ++ (if enableVideo then [
+    "--with-gtk=gtk3"
+  ] else [
     "--disable-video"
     "--without-gtk"
     "--without-qt"
-  ];
+  ]);
 
   dontWrapQtApps = true;
+  dontWrapGApps = true;
 
   postFixup = lib.optionalString enableVideo ''
+    wrapProgram "$out/bin/zbarcam-gtk" "''${gappsWrapperArgs[@]}"
     wrapQtApp "$out/bin/zbarcam-qt"
   '';
 
