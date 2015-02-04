From: "Marcus Crestani" <crestani@informatik.uni-tuebingen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] libev: Enable on all platforms.
Date: Wed, 04 Feb 2015 07:07:03 +0000
Message-ID: <6135.patch.455d9600e1da@nixpkgs.nixlore.dev>
In-Reply-To: <6135@nixpkgs.nixlore.dev>
References: <6135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6135/commits/455d9600e1dadc5c34d2dbdee81f9c77fcabff49
X-GitHub-Login: cresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libev/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libev/default.nix b/pkgs/development/libraries/libev/default.nix
index b0c74c9e54c4..6b070c170c7d 100644
--- a/pkgs/development/libraries/libev/default.nix
+++ b/pkgs/development/libraries/libev/default.nix
@@ -20,7 +20,6 @@ rec {
     maintainers = [
       a.lib.maintainers.raskin
     ];
-    platforms = with a.lib.platforms;
-      linux ++ freebsd;
+    platforms = a.lib.platforms.all;
   };
 }
