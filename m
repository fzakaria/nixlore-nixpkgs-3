From: "michael bishop" <cleverca22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] toxvpn: 20160606 -> 2016-09-09
Date: Thu, 18 Aug 2016 15:14:58 +0000
Message-ID: <17825.patch.2d6443aa71a2@nixpkgs.nixlore.dev>
In-Reply-To: <17825@nixpkgs.nixlore.dev>
References: <17825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17825/commits/2d6443aa71a2565626a284c1d3d6c48ca9fb15f5
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #18459
---
 pkgs/tools/networking/toxvpn/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/networking/toxvpn/default.nix b/pkgs/tools/networking/toxvpn/default.nix
index 59aad8d95483..29b1ec5f39c4 100644
--- a/pkgs/tools/networking/toxvpn/default.nix
+++ b/pkgs/tools/networking/toxvpn/default.nix
@@ -4,23 +4,23 @@ with lib;
 
 let
   libtoxcoreLocked = stdenv.lib.overrideDerivation libtoxcore (oldAttrs: {
-    name = "libtoxcore-20160319";
+    name = "libtoxcore-2016-09-07";
     src = fetchFromGitHub {
-      owner  = "irungentoo";
+      owner  = "TokTok";
       repo   = "toxcore";
-      rev = "532629d486e3361c7d8d95b38293cc7d61dc4ee5";
-      sha256 = "0x8mjrjiafgia9vy7w4zhfzicr2fljx8xgm2ppi4kva2r2z1wm2f";
+      rev    = "3521898b0cbf398d882496f6382f6c4ea1c23bc1";
+      sha256 = "1jvf0v9cqwd4ssj1iarhgsr05qg48v7yvmbnn3k01jy0lqci8iaq";
     };
   });
 
 in stdenv.mkDerivation {
-  name = "toxvpn-20160606";
+  name = "toxvpn-2016-09-09";
 
   src = fetchFromGitHub {
     owner  = "cleverca22";
     repo   = "toxvpn";
-    rev    = "50a0a439a6b11579bab7cc0744a18a9addc5eb5c";
-    sha256 = "12dkvsqs4fljwa1367jzqaynf6i8c98y9fs2lm2mqp3wkw0r3rg9";
+    rev    = "6e188f26fff8bddc1014ee3cc7a7423f9f344a09";
+    sha256 = "1bshc6pzk7z7q7g17cwx9gmlcyzn4szqvdiy0ihbk2xmx9k31c6p";
   };
 
   buildInputs = [ cmake libtoxcoreLocked jsoncpp libsodium libcap ] ++ optional (systemd != null) systemd;
