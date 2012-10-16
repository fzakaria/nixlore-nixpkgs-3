From: "Eduard Carreras" <ecarreras@gisce.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Change copy file to symbolic link
Date: Tue, 16 Oct 2012 16:44:10 +0000
Message-ID: <156.patch.9acffb949d4c@nixpkgs.nixlore.dev>
In-Reply-To: <156@nixpkgs.nixlore.dev>
References: <156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156/commits/9acffb949d4cdd26bdf719cd84f8838691ad7266
X-GitHub-Login: ecarreras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/eclipse/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/eclipse/default.nix b/pkgs/applications/editors/eclipse/default.nix
index 628618cfd945..944dad214700 100644
--- a/pkgs/applications/editors/eclipse/default.nix
+++ b/pkgs/applications/editors/eclipse/default.nix
@@ -50,7 +50,7 @@ let
         mkdir -p $out/share/applications
         cp ${desktopItem}/share/applications/* $out/share/applications
         mkdir -p $out/share/pixmaps
-        cp $out/eclipse/icon.xpm $out/share/pixmaps/eclipse.xpm
+        ln -s $out/eclipse/icon.xpm $out/share/pixmaps/eclipse.xpm
       ''; # */
 
       meta = {
