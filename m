From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] xterm: Fix license from BSD to 'mit', don't use string
Date: Tue, 02 Jan 2018 18:33:02 +0000
Message-ID: <33340.patch.9d2c5010fb9c@nixpkgs.nixlore.dev>
In-Reply-To: <33340@nixpkgs.nixlore.dev>
References: <33340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33340/commits/9d2c5010fb9c4d1d84e79fc3000a0c42c44572e5
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inspecting source suggests it's MIT-X11;
don't see mention of BSD licensing.

https://repology.org/metapackage/xterm/information
shows we're currently only one marking it as BSD.
---
 pkgs/applications/misc/xterm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/xterm/default.nix b/pkgs/applications/misc/xterm/default.nix
index 1909c48dbd4a..838043881e44 100644
--- a/pkgs/applications/misc/xterm/default.nix
+++ b/pkgs/applications/misc/xterm/default.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     homepage = http://invisible-island.net/xterm;
-    license = "BSD";
+    license = with stdenv.lib.licenses; [ mit ];
     maintainers = with stdenv.lib.maintainers; [viric vrthra];
     platforms = with stdenv.lib.platforms; linux ++ darwin;
   };
