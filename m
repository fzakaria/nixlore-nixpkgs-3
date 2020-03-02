From: "ash lea" <example@thisismyactual.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ufraw: don't hardcode gimp plugin dir
Date: Mon, 02 Mar 2020 22:35:08 +0000
Message-ID: <81563.patch.32c6b6f813e5@nixpkgs.nixlore.dev>
In-Reply-To: <81563@nixpkgs.nixlore.dev>
References: <81563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81563/commits/32c6b6f813e58d9f194546140f7d9a277ce8726f
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/ufraw/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/ufraw/default.nix b/pkgs/applications/graphics/ufraw/default.nix
index 131d83f0d58e..038a99838461 100644
--- a/pkgs/applications/graphics/ufraw/default.nix
+++ b/pkgs/applications/graphics/ufraw/default.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation {
   ] ++ stdenv.lib.optional withGimpPlugin "--with-gimp";
 
   postInstall = stdenv.lib.optionalString withGimpPlugin ''
-    moveToOutput "lib/gimp" "$gimpPlugin"
+    moveToOutput ${gimp.targetPluginDir} "$gimpPlugin"
   '';
 
   meta = with stdenv.lib; {
