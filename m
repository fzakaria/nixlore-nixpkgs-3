From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] inziu-iosevka: disable hydra build due its size
Date: Wed, 25 Apr 2018 11:52:53 +0000
Message-ID: <39477.patch.8440100b4f88@nixpkgs.nixlore.dev>
In-Reply-To: <39477@nixpkgs.nixlore.dev>
References: <39477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39477/commits/8440100b4f88e3ac9e1816a72f7f2e6a4c9719d9
X-GitHub-Login: ChengCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build is i/o bound
---
 pkgs/data/fonts/inziu-iosevka/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/data/fonts/inziu-iosevka/default.nix b/pkgs/data/fonts/inziu-iosevka/default.nix
index 536f5cb0c61d..f76e4cb61df0 100644
--- a/pkgs/data/fonts/inziu-iosevka/default.nix
+++ b/pkgs/data/fonts/inziu-iosevka/default.nix
@@ -27,5 +27,7 @@ stdenv.mkDerivation rec {
     license = licenses.ofl;
     maintainers = [ maintainers.ChengCat ];
     platforms = platforms.all;
+    # large package, mainly i/o bound
+    hydraPlatforms = [];
   };
 }
