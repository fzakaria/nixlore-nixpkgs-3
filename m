From: "Eduard Carreras" <ecarreras@gisce.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Put eclipse icon into share/pixmaps
Date: Tue, 16 Oct 2012 16:44:09 +0000
Message-ID: <156.patch.d22e3a02fdd9@nixpkgs.nixlore.dev>
In-Reply-To: <156@nixpkgs.nixlore.dev>
References: <156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156/commits/d22e3a02fdd9a58c8df485228c0df250ac9e43d0
X-GitHub-Login: ecarreras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/eclipse/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/eclipse/default.nix b/pkgs/applications/editors/eclipse/default.nix
index af71e89a4166..628618cfd945 100644
--- a/pkgs/applications/editors/eclipse/default.nix
+++ b/pkgs/applications/editors/eclipse/default.nix
@@ -49,6 +49,8 @@ let
         # Create desktop item.
         mkdir -p $out/share/applications
         cp ${desktopItem}/share/applications/* $out/share/applications
+        mkdir -p $out/share/pixmaps
+        cp $out/eclipse/icon.xpm $out/share/pixmaps/eclipse.xpm
       ''; # */
 
       meta = {
