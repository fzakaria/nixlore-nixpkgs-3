From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] Fix infinite loop in fontconfig-ultimate.nix
Date: Fri, 13 Mar 2015 23:21:35 +0000
Message-ID: <6794.patch.9f2865515de2@nixpkgs.nixlore.dev>
In-Reply-To: <6794@nixpkgs.nixlore.dev>
References: <6794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6794/commits/9f2865515de2148dd35b720d4592783617e4e177
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the new evaluation of arguments, pkgs is now defined by the
configuration, which implies that option declaration with pkgs.lib
will cause an infinite loop.
---
 nixos/modules/config/fonts/fontconfig-ultimate.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/config/fonts/fontconfig-ultimate.nix b/nixos/modules/config/fonts/fontconfig-ultimate.nix
index 853f253ff9bc..02568f9de51e 100644
--- a/nixos/modules/config/fonts/fontconfig-ultimate.nix
+++ b/nixos/modules/config/fonts/fontconfig-ultimate.nix
@@ -1,6 +1,6 @@
-{ config, pkgs, ... }:
+{ config, pkgs, lib, ... }:
 
-with pkgs.lib;
+with lib;
 
 let fcBool = x: if x then "<bool>true</bool>" else "<bool>false</bool>";
 in
