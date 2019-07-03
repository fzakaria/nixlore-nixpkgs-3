From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redeclipse: fix license info
Date: Wed, 03 Jul 2019 03:41:38 +0000
Message-ID: <64228.patch.bc1fbcf67465@nixpkgs.nixlore.dev>
In-Reply-To: <64228@nixpkgs.nixlore.dev>
References: <64228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64228/commits/bc1fbcf67465fb9b67b023f8edf52893f4bd9998
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/redeclipse/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/games/redeclipse/default.nix b/pkgs/games/redeclipse/default.nix
index 2825c184bc5a..fe8fb5243b84 100644
--- a/pkgs/games/redeclipse/default.nix
+++ b/pkgs/games/redeclipse/default.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
       cp -R -t $out/share/redeclipse/data/ data/*
   '';
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "A first person arena shooter, featuring parkour, impulse boosts, and more.";
     longDescription = ''
       Red Eclipse is a fun-filled new take on the first person arena shooter,
@@ -48,10 +48,10 @@ stdenv.mkDerivation rec {
       toward balanced gameplay, with a general theme of agility in a variety of
       environments.
     '';
-    homepage = https://www.redeclipse.net;
-    license = with stdenv.lib.licenses; [ zlib cc-by-sa-30 ];
-    maintainers = with stdenv.lib.maintainers; [ lambda-11235 ];
-    platforms = stdenv.lib.platforms.linux;
+    homepage = "https://www.redeclipse.net";
+    license = with licenses; [ licenses.zlib cc-by-sa-30 ];
+    maintainers = with maintainers; [ lambda-11235 ];
+    platforms = platforms.linux;
     hydraPlatforms = [];
   };
 }
