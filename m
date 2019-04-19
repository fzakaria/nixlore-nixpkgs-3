From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] phpPackages.v8js: mark broken
Date: Fri, 19 Apr 2019 19:40:30 +0000
Message-ID: <59904.patch.c3d069ec2657@nixpkgs.nixlore.dev>
In-Reply-To: <59904@nixpkgs.nixlore.dev>
References: <59904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59904/commits/c3d069ec265796a7c888556c05771380bbdb8647
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/php-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index a990b1af60e1..b7a3eb395e6e 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -444,6 +444,7 @@ let
 
     buildInputs = [ pkgs.v8_6_x ];
     configureFlags = [ "--with-v8js=${pkgs.v8_6_x}" ];
+    meta.broken = true;
   };
 
   xdebug = buildPecl rec {
