From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] Revert "Add release build flag"
Date: Wed, 12 Jul 2017 04:39:23 +0000
Message-ID: <27321.patch.9dd2c39eb83a@nixpkgs.nixlore.dev>
In-Reply-To: <27321@nixpkgs.nixlore.dev>
References: <27321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27321/commits/9dd2c39eb83aba01c5381ea82f23ab09f5b558d1
X-GitHub-Login: billksun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit afabd63db0ad68348909c67b488787501b7991bb.
---
 pkgs/applications/misc/keepassx/community.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/misc/keepassx/community.nix b/pkgs/applications/misc/keepassx/community.nix
index 0c6647d52db3..6ae86486b47b 100644
--- a/pkgs/applications/misc/keepassx/community.nix
+++ b/pkgs/applications/misc/keepassx/community.nix
@@ -20,7 +20,6 @@ stdenv.mkDerivation rec {
     "-DWITH_GUI_TESTS=ON" 
     "-DWITH_XC_AUTOTYPE=ON"
     "-DWITH_XC_YUBIKEY=ON"
-    "-DCMAKE_BUILD_TYPE=Release"
   ] ++ (optional withKeePassHTTP "-DWITH_XC_HTTP=ON");
 
   doCheck = true;
