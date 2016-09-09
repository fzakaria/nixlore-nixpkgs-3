From: "michael bishop" <cleverca22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toxvpn: 20160606 -> 20160909
Date: Fri, 09 Sep 2016 08:30:31 +0000
Message-ID: <18459.patch.c04ce3e0e3eb@nixpkgs.nixlore.dev>
In-Reply-To: <18459@nixpkgs.nixlore.dev>
References: <18459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18459/commits/c04ce3e0e3eb3fc83ae6b081227c5ae8d0cfe1c7
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/toxvpn/default.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/networking/toxvpn/default.nix b/pkgs/tools/networking/toxvpn/default.nix
index 59aad8d95483..311327101a2e 100644
--- a/pkgs/tools/networking/toxvpn/default.nix
+++ b/pkgs/tools/networking/toxvpn/default.nix
@@ -4,23 +4,23 @@ with lib;
 
 let
   libtoxcoreLocked = stdenv.lib.overrideDerivation libtoxcore (oldAttrs: {
-    name = "libtoxcore-20160319";
+    name = "libtoxcore-20160907";
     src = fetchFromGitHub {
-      owner  = "irungentoo";
-      repo   = "toxcore";
-      rev = "532629d486e3361c7d8d95b38293cc7d61dc4ee5";
-      sha256 = "0x8mjrjiafgia9vy7w4zhfzicr2fljx8xgm2ppi4kva2r2z1wm2f";
+      owner = "TokTok";
+      repo = "toxcore";
+      rev = "3521898b0cbf398d882496f6382f6c4ea1c23bc1";
+      sha256 = "1jvf0v9cqwd4ssj1iarhgsr05qg48v7yvmbnn3k01jy0lqci8iaq";
     };
   });
 
 in stdenv.mkDerivation {
-  name = "toxvpn-20160606";
+  name = "toxvpn-20160909";
 
   src = fetchFromGitHub {
     owner  = "cleverca22";
     repo   = "toxvpn";
-    rev    = "50a0a439a6b11579bab7cc0744a18a9addc5eb5c";
-    sha256 = "12dkvsqs4fljwa1367jzqaynf6i8c98y9fs2lm2mqp3wkw0r3rg9";
+    rev    = "6e188f26fff8bddc1014ee3cc7a7423f9f344a09";
+    sha256 = "1bshc6pzk7z7q7g17cwx9gmlcyzn4szqvdiy0ihbk2xmx9k31c6p";
   };
 
   buildInputs = [ cmake libtoxcoreLocked jsoncpp libsodium libcap ] ++ optional (systemd != null) systemd;
