From: "Lukasz Czyzykowski" <lukasz.czyzykowski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bup: enable darwin build
Date: Fri, 19 May 2017 11:56:28 +0000
Message-ID: <25913.patch.4a9b30028d4a@nixpkgs.nixlore.dev>
In-Reply-To: <25913@nixpkgs.nixlore.dev>
References: <25913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25913/commits/4a9b30028d4acac2cab98990bb7d354be15c48e2
X-GitHub-Login: czyzykowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package builds fine on macOS.
---
 pkgs/tools/backup/bup/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/backup/bup/default.nix b/pkgs/tools/backup/bup/default.nix
index 0d60930b1fb4..ae8752aa7c12 100644
--- a/pkgs/tools/backup/bup/default.nix
+++ b/pkgs/tools/backup/bup/default.nix
@@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
       Capable of doing *fast* incremental backups of virtual machine images.
     '';
 
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
     maintainers = with maintainers; [ muflax ];
   };
 }
