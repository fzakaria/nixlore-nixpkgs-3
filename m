From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] Remove mesonFlags that are equal to the default
Date: Fri, 29 Mar 2019 07:33:28 +0000
Message-ID: <58522.patch.74eb201cb6ce@nixpkgs.nixlore.dev>
In-Reply-To: <58522@nixpkgs.nixlore.dev>
References: <58522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58522/commits/74eb201cb6ced7e9bf4225c55e9fef9a873b30da
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/weston/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/applications/window-managers/weston/default.nix b/pkgs/applications/window-managers/weston/default.nix
index 4c0a72ef1e90..0d7d02a2eacc 100644
--- a/pkgs/applications/window-managers/weston/default.nix
+++ b/pkgs/applications/window-managers/weston/default.nix
@@ -25,14 +25,7 @@ stdenv.mkDerivation rec {
   ];
 
   mesonFlags= [
-    "-Dbackend-x11=true"
-    "-Dbackend-drm=true"
-    "-Dbackend-wayland=true"
-    "-Dbackend-headless=true"
-    "-Dbackend-fbdev=true"
     "-Dbackend-rdp=${boolToString (freerdp != null)}"
-    "-Dscreenshare=true"
-    "-Dweston-launch=true"
     "-Dremoting=false" # TODO
     "-Dsimple-dmabuf-drm=auto"
     "-Dtest-junit-xml=false"
