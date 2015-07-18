From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/75] Use stdenv.shell instead of /bin/sh
Date: Sat, 18 Jul 2015 16:55:23 +0000
Message-ID: <8881.patch.bf14b811177b@nixpkgs.nixlore.dev>
In-Reply-To: <8881@nixpkgs.nixlore.dev>
References: <8881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8881/commits/bf14b811177bae0e5e44c0b2b80a4ca7abfd9b39
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/kdewrapper/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/kdewrapper/default.nix b/pkgs/build-support/kdewrapper/default.nix
index 64dfd7d0ca6b..f073968ab80c 100644
--- a/pkgs/build-support/kdewrapper/default.nix
+++ b/pkgs/build-support/kdewrapper/default.nix
@@ -3,7 +3,7 @@
 /* Supply a KDE program, and it will have the necessary KDE vars to
   get icons, mime types, etc. working.
   For example:
-  
+
   packageOverrides = pkgs : {
     kdenliveWrapped = kde4.wrapper kde4.kdenlive;
   };
@@ -28,10 +28,10 @@ stdenv.mkDerivation {
       KDEDIRS=$a''${KDEDIRS:+:}$KDEDIRS
       QT_PLUGIN_PATH=$a/lib/qt4/plugins:$a/lib/kde4/plugins''${QT_PLUGIN_PATH:+:}$QT_PLUGIN_PATH
     done
-    for a in ${program}/bin/*; do 
-      PROG=$out/bin/`basename $a` 
+    for a in ${program}/bin/*; do
+      PROG=$out/bin/`basename $a`
     cat > $PROG << END
-    #!/bin/sh
+    #! ${stdenv.shell}
     export KDEDIRS=$KDEDIRS\''${KDEDIRS:+:}\$KDEDIRS
     export QT_PLUGIN_PATH=$QT_PLUGIN_PATH\''${QT_PLUGIN_PATH:+:}\$QT_PLUGIN_PATH
     exec $a "\$@"
