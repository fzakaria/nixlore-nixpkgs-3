From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] Fix the usage of Dxwayland
Date: Fri, 29 Mar 2019 07:33:29 +0000
Message-ID: <58522.patch.063555579ec9@nixpkgs.nixlore.dev>
In-Reply-To: <58522@nixpkgs.nixlore.dev>
References: <58522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58522/commits/063555579ec990d8bec5a7ef8df9564934746fa5
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default is true so only false makes a difference.
---
 pkgs/applications/window-managers/weston/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/weston/default.nix b/pkgs/applications/window-managers/weston/default.nix
index 0d7d02a2eacc..0525b7e48fab 100644
--- a/pkgs/applications/window-managers/weston/default.nix
+++ b/pkgs/applications/window-managers/weston/default.nix
@@ -32,8 +32,8 @@ stdenv.mkDerivation rec {
     #"--enable-clients"
     #"--disable-setuid-install" # prevent install target to chown root weston-launch, which fails
     "-Dbackend-drm-screencast-vaapi=${boolToString (vaapi != null)}"
+    "-Dxwayland=${boolToString (xwayland != null)}" # Default is true!
   ] ++ optionals (xwayland != null) [
-    "-Dxwayland=true"
     "-Dxwayland-path=${xwayland.out}/bin/Xwayland"
   ];
 
