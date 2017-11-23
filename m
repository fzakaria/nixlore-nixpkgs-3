From: "Piotr Bogdan" <ppbogdan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests: set time zone for WordPress test
Date: Thu, 23 Nov 2017 19:20:15 +0000
Message-ID: <31983.patch.84c75f5f87d2@nixpkgs.nixlore.dev>
In-Reply-To: <31983@nixpkgs.nixlore.dev>
References: <31983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31983/commits/84c75f5f87d2dc8503979b2db3474e12354e7000
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

otherwise it won't evaluate - https://github.com/NixOS/nixpkgs/pull/31044
---
 nixos/tests/wordpress.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/wordpress.nix b/nixos/tests/wordpress.nix
index c51306a8c7a0..66e1173fb834 100644
--- a/nixos/tests/wordpress.nix
+++ b/nixos/tests/wordpress.nix
@@ -10,6 +10,7 @@ import ./make-test.nix ({ pkgs, ... }:
     { web =
         { config, pkgs, ... }:
         {
+          time.timeZone = "UTC";
           services.mysql = {
             enable = true;
             package = pkgs.mysql;
