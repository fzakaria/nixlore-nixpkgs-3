From: "Andrew Cann" <shum@canndrew.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] houdini: small improvements
Date: Wed, 12 Jul 2017 10:58:03 +0000
Message-ID: <27326.patch.41802312fb90@nixpkgs.nixlore.dev>
In-Reply-To: <27326@nixpkgs.nixlore.dev>
References: <27326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27326/commits/41802312fb904d9ec8fe80f590a5a91217f7d153
X-GitHub-Login: canndrew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add myself as maintainer.
Add url to missing file message.
---
 pkgs/applications/misc/houdini/runtime.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/houdini/runtime.nix b/pkgs/applications/misc/houdini/runtime.nix
index 0e515141ef4e..bfd53ef835d8 100644
--- a/pkgs/applications/misc/houdini/runtime.nix
+++ b/pkgs/applications/misc/houdini/runtime.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
     sha256 = "1laxncwgsr4hj53bn4pn9ibv3pkrpliwxlx0558wgnhq42js3wvl";
     message = ''
       This nix expression requires that ${name} is already part of the store.
-      Download it from SideFX's website and add it to the nix store with:
+      Download it from https://sidefx.com and add it to the nix store with:
         
           nix-prefetch-url <URL>
 
@@ -70,6 +70,7 @@ stdenv.mkDerivation rec {
     homepage = "https://sidefx.com";
     license = stdenv.lib.licenses.unfree;
     platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.canndrew ];
   };
 }
 
