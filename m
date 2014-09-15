From: "wyvie" <elijahrum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Fixed mudlet version and resources
Date: Mon, 15 Sep 2014 07:42:52 +0000
Message-ID: <4089.patch.5b313de3fd23@nixpkgs.nixlore.dev>
In-Reply-To: <4089@nixpkgs.nixlore.dev>
References: <4089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4089/commits/5b313de3fd23580570ee420e554cc6121c69e4a3
X-GitHub-Login: alicerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/mudlet/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/mudlet/default.nix b/pkgs/games/mudlet/default.nix
index 515c61b4c383..ea507526dea0 100644
--- a/pkgs/games/mudlet/default.nix
+++ b/pkgs/games/mudlet/default.nix
@@ -1,7 +1,7 @@
 { fetchurl, pkgs, stdenv, qt5, yajl, gl117, zziplib, quazip, zlib, zip, lua5_1, hunspell, boost, libzip }:
 
 stdenv.mkDerivation rec {
-  name = "mudlet-2.0";
+  name = "mudlet-2.1";
 
   src = fetchurl {
     url = "http://sourceforge.net/code-snapshots/git/m/mu/mudlet/code.git/mudlet-code-f30a55f176c853d1b4ef9f0da8069213f27eaa57.zip";
@@ -18,7 +18,11 @@ stdenv.mkDerivation rec {
     mkdir -pv $out;
     mkdir -pv ${bin_dir};
     cp mudlet ${bin_dir};
+    cp LuaGlobal.lua ${bin_dir};
     cp -r mudlet-lua ${bin_dir};
+    cp -r doc ${bin_dir};
+    cp -r icons ${bin_dir};
+    cp -r fonts ${bin_dir};
   '';
 
   patches = [ ./libs.patch ];
