From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] frogatto: add desktopItem to paths to link
Date: Thu, 27 Dec 2018 20:45:27 +0000
Message-ID: <52989.patch.f457bdbfdba8@nixpkgs.nixlore.dev>
In-Reply-To: <52989@nixpkgs.nixlore.dev>
References: <52989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52989/commits/f457bdbfdba82cae509dc3fbb869cfc19adb9cde
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/frogatto/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/frogatto/default.nix b/pkgs/games/frogatto/default.nix
index 126e87bfa137..53be638e753a 100644
--- a/pkgs/games/frogatto/default.nix
+++ b/pkgs/games/frogatto/default.nix
@@ -20,14 +20,17 @@ in buildEnv rec {
 
   buildInputs = [ makeWrapper ];
   paths = [ engine data desktopItem ];
-  pathsToLink = [ "/bin" "/share/frogatto/data" "/share/frogatto/images" "/share/frogatto/modules" ];
+  pathsToLink = [
+    "/bin"
+    "/share/frogatto/data"
+    "/share/frogatto/images"
+    "/share/frogatto/modules"
+    "/share/applications"
+  ];
 
   postBuild = ''
     wrapProgram $out/bin/frogatto \
       --run "cd $out/share/frogatto"
-
-    mkdir -p $out/share/applications
-    ln -s ${desktopItem}/share/applications/* $out/share/applications/
   '';
 
   meta = with stdenv.lib; {
