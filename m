From: "wyvie" <elijahrum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Moved executable from bin, replaced with symlink
Date: Mon, 15 Sep 2014 07:42:53 +0000
Message-ID: <4089.patch.e6a9c4a9b4e8@nixpkgs.nixlore.dev>
In-Reply-To: <4089@nixpkgs.nixlore.dev>
References: <4089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4089/commits/e6a9c4a9b4e8d914af1fae26839d43f116c3216d
X-GitHub-Login: alicerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/mudlet/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/games/mudlet/default.nix b/pkgs/games/mudlet/default.nix
index ea507526dea0..5ea18f7a92fb 100644
--- a/pkgs/games/mudlet/default.nix
+++ b/pkgs/games/mudlet/default.nix
@@ -17,12 +17,14 @@ stdenv.mkDerivation rec {
   in ''
     mkdir -pv $out;
     mkdir -pv ${bin_dir};
-    cp mudlet ${bin_dir};
-    cp LuaGlobal.lua ${bin_dir};
-    cp -r mudlet-lua ${bin_dir};
-    cp -r doc ${bin_dir};
-    cp -r icons ${bin_dir};
-    cp -r fonts ${bin_dir};
+    cp mudlet $out;
+    cp LuaGlobal.lua $out;
+    cp -r mudlet-lua $out;
+    cp -r doc $out;
+    cp -r icons $out;
+    cp -r fonts $out;
+
+    ln -s $out/mudlet ${bin_dir}/mudlet;
   '';
 
   patches = [ ./libs.patch ];
