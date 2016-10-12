From: "sternenseemann" <git@lukasepple.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libhttpseverywhere: build api documentation
Date: Wed, 12 Oct 2016 10:58:03 +0000
Message-ID: <19479.patch.b004070465dc@nixpkgs.nixlore.dev>
In-Reply-To: <19479@nixpkgs.nixlore.dev>
References: <19479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19479/commits/b004070465dc8027f8a4991d6028a1e98d1e991c
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a workaround for a bug in meson (https://github.com/mesonbuild/meson/issues/894)
---
 pkgs/development/libraries/libhttpseverywhere/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libhttpseverywhere/default.nix b/pkgs/development/libraries/libhttpseverywhere/default.nix
index 304bfcd85603..27891fc4e4a2 100644
--- a/pkgs/development/libraries/libhttpseverywhere/default.nix
+++ b/pkgs/development/libraries/libhttpseverywhere/default.nix
@@ -22,7 +22,10 @@ stdenv.mkDerivation rec {
     meson.py --prefix "$out" ..
   '';
 
-  buildPhase = "ninja";
+  buildPhase = ''
+    ninja
+    ninja devhelp
+  '';
 
   installPhase = "ninja install";
 
