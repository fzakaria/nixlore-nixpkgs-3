From: "Henry Till" <henrytill@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpsl: add darwin to meta.platforms
Date: Fri, 15 May 2015 07:11:54 +0000
Message-ID: <7848.patch.229c442e2cf0@nixpkgs.nixlore.dev>
In-Reply-To: <7848@nixpkgs.nixlore.dev>
References: <7848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7848/commits/229c442e2cf004c239ef84936d37134f60ef4ea0
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libpsl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libpsl/default.nix b/pkgs/development/libraries/libpsl/default.nix
index f1c54d5cf5fd..d642309ed746 100644
--- a/pkgs/development/libraries/libpsl/default.nix
+++ b/pkgs/development/libraries/libpsl/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = http://rockdaboot.github.io/libpsl/;
     license = with licenses; mit;
-    platforms = with platforms; linux;
+    platforms = with platforms; linux ++ darwin;
     maintainers = with maintainers; [ nckx ];
   };
 
