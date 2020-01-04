From: "Daniel Fullmer" <danielrf12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zerotierone: add arm platform
Date: Sat, 04 Jan 2020 01:31:04 +0000
Message-ID: <76916.patch.115534cf8c82@nixpkgs.nixlore.dev>
In-Reply-To: <76916@nixpkgs.nixlore.dev>
References: <76916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76916/commits/115534cf8c8219402b3870d157cbc8b198fd8d24
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on raspberry pi 1.
---
 pkgs/tools/networking/zerotierone/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/zerotierone/default.nix b/pkgs/tools/networking/zerotierone/default.nix
index dd4b9aed4889..da5b8837523d 100644
--- a/pkgs/tools/networking/zerotierone/default.nix
+++ b/pkgs/tools/networking/zerotierone/default.nix
@@ -47,6 +47,6 @@ stdenv.mkDerivation rec {
     homepage = https://www.zerotier.com;
     license = licenses.bsl11;
     maintainers = with maintainers; [ sjmackenzie zimbatm ehmry obadz danielfullmer ];
-    platforms = platforms.x86_64 ++ platforms.aarch64;
+    platforms = with platforms; x86_64 ++ aarch64 ++ arm;
   };
 }
