From: "Nathan Smyth" <nathan.smyth@mongodb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/24] fix: Make the 3.4 mongodb high priority
Date: Tue, 25 Feb 2020 14:34:25 +0000
Message-ID: <81027.patch.6b7bf72a2af8@nixpkgs.nixlore.dev>
In-Reply-To: <81027@nixpkgs.nixlore.dev>
References: <81027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81027/commits/6b7bf72a2af8d4de7b9a88b489c4f5501352357f
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 972e51c57f07..1c8efa4e6474 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15609,7 +15609,7 @@ in
   };
   mysql = mariadb; # TODO: move to aliases.nix
 
-  mongodb = mongodb-3_4;
+  mongodb = hiPrio mongodb-3_4;
   
   mongodb-3_4 = callPackage ../servers/nosql/mongodb/v3_4.nix {
     sasl = cyrus_sasl;
