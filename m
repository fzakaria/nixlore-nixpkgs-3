From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] Apply the suggestion from jtojnar (remove redundant stdenv.lib)
Date: Fri, 29 Mar 2019 07:33:27 +0000
Message-ID: <58522.patch.d674a4922c42@nixpkgs.nixlore.dev>
In-Reply-To: <58522@nixpkgs.nixlore.dev>
References: <58522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58522/commits/d674a4922c42d65beaf299002a33f387675a9329
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GitHub GUI didn't let me do this...
---
 pkgs/applications/window-managers/weston/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/weston/default.nix b/pkgs/applications/window-managers/weston/default.nix
index 1433448c5cf2..4c0a72ef1e90 100644
--- a/pkgs/applications/window-managers/weston/default.nix
+++ b/pkgs/applications/window-managers/weston/default.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     #"--enable-clients"
     #"--disable-setuid-install" # prevent install target to chown root weston-launch, which fails
     "-Dbackend-drm-screencast-vaapi=${boolToString (vaapi != null)}"
-  ] ++ stdenv.lib.optionals (xwayland != null) [
+  ] ++ optionals (xwayland != null) [
     "-Dxwayland=true"
     "-Dxwayland-path=${xwayland.out}/bin/Xwayland"
   ];
