From: "Sage Raflik" <neonfuz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] eureka-editor: added .desktop, icon, and manpage files
Date: Sat, 28 Jul 2018 07:53:08 +0000
Message-ID: <44171.patch.a4df2f6aed5a@nixpkgs.nixlore.dev>
In-Reply-To: <44171@nixpkgs.nixlore.dev>
References: <44171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44171/commits/a4df2f6aed5a9b53a71a22b13b85504f4b165233
X-GitHub-Login: neonfuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/eureka-editor/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/eureka-editor/default.nix b/pkgs/games/eureka-editor/default.nix
index c0604e0b12b2..b8bd0a59bea2 100644
--- a/pkgs/games/eureka-editor/default.nix
+++ b/pkgs/games/eureka-editor/default.nix
@@ -22,7 +22,12 @@ stdenv.mkDerivation rec {
       --replace "-o root " ""
   '';
 
-  preInstall = "mkdir -p $out/bin";
+  preInstall = ''
+    mkdir -p $out/bin $out/share/applications $out/share/icons $out/man/man6
+    cp misc/eureka.desktop $out/share/applications
+    cp misc/eureka.ico $out/share/icons
+    cp misc/eureka.6 $out/man/man6
+  '';
 
   meta = with stdenv.lib; {
     homepage = http://eureka-editor.sourceforge.net;
