From: "Kranium Gikos Mendoza" <kranium@gikos.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dconf: disable tests on armv7l
Date: Sun, 09 Jun 2019 14:09:58 +0000
Message-ID: <62898.patch.b0aa6aea86a8@nixpkgs.nixlore.dev>
In-Reply-To: <62898@nixpkgs.nixlore.dev>
References: <62898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62898/commits/b0aa6aea86a89831375472c65e87a1cece899252
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/core/dconf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome-3/core/dconf/default.nix b/pkgs/desktops/gnome-3/core/dconf/default.nix
index e20804d9e621..04884dbc435e 100644
--- a/pkgs/desktops/gnome-3/core/dconf/default.nix
+++ b/pkgs/desktops/gnome-3/core/dconf/default.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     "-Dgtk_doc=true"
   ];
 
-  doCheck = !stdenv.isAarch64;
+  doCheck = (!stdenv.isAarch32 && !stdenv.isAarch64);
 
   passthru = {
     updateScript = gnome3.updateScript {
