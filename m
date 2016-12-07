From: "romildo" <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] numix-icon-theme-square: exclude darwin from platforms
Date: Wed, 07 Dec 2016 20:21:20 +0000
Message-ID: <20988.patch.ef0ef3e99ea4@nixpkgs.nixlore.dev>
In-Reply-To: <20988@nixpkgs.nixlore.dev>
References: <20988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20988/commits/ef0ef3e99ea49c33ae66ed56bea6ba341cad8206
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis reports hash mismatch during the darwin build, although the
hash has been obtained using 'nix-prefetch-url' (on NixOS). Exclude
darwin from platforms until the cause is identified.
---
 pkgs/data/icons/numix-icon-theme-square/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/icons/numix-icon-theme-square/default.nix b/pkgs/data/icons/numix-icon-theme-square/default.nix
index 1e63bcde6e01..4485351b9c39 100644
--- a/pkgs/data/icons/numix-icon-theme-square/default.nix
+++ b/pkgs/data/icons/numix-icon-theme-square/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     description = "Numix icon theme (square version)";
     homepage = https://numixproject.org;
     license = licenses.gpl3;
-    platforms = platforms.all;
+    platforms = with platforms; allBut darwin;
     maintainers = with maintainers; [ romildo ];
   };
 }
