From: =?utf-8?q?Carles_Pag=C3=A8s?= <page@ruiec.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] calligra: mark broken
Date: Mon, 01 Apr 2019 23:15:34 +0000
Message-ID: <58719.patch.44346895b10a@nixpkgs.nixlore.dev>
In-Reply-To: <58719@nixpkgs.nixlore.dev>
References: <58719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58719/commits/44346895b10af7dbba79baa0c3e309411e6fe32b
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to start, kde home not found.
---
 pkgs/applications/office/calligra/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/office/calligra/default.nix b/pkgs/applications/office/calligra/default.nix
index a7c6165bdd2b..4a050eb5d749 100644
--- a/pkgs/applications/office/calligra/default.nix
+++ b/pkgs/applications/office/calligra/default.nix
@@ -65,5 +65,7 @@ mkDerivation rec {
     maintainers = with maintainers; [ phreedom ebzzry zraexy ];
     platforms = platforms.linux;
     license = with licenses; [ gpl2 lgpl2 ];
+    hydraPlatforms = [];
+    broken = true; # fails to start, kde home not found
   };
 }
