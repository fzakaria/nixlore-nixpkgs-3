From: "Michishige Kaito" <me@mkaito.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add missing package `factorio-headless-experimental`
Date: Wed, 04 Apr 2018 12:20:28 +0000
Message-ID: <38427.patch.ff20c6c76579@nixpkgs.nixlore.dev>
In-Reply-To: <38427@nixpkgs.nixlore.dev>
References: <38427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38427/commits/ff20c6c765798c23e01d0278e6ed18dcd1012360
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All combinations of headless/alpha and stable/experimental were present,
except for this one.
---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 073596951efa..9ba6459ce848 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -612,7 +612,7 @@ with pkgs;
   container-linux-config-transpiler = callPackage ../development/tools/container-linux-config-transpiler { };
 
   cconv = callPackage ../tools/text/cconv { };
-  
+
   chkcrontab = callPackage ../tools/admin/chkcrontab { };
 
   djmount = callPackage ../tools/filesystems/djmount { };
@@ -18925,6 +18925,8 @@ with pkgs;
 
   factorio-headless = callPackage ../games/factorio { releaseType = "headless"; };
 
+  factorio-headless-experimental = callPackage ../games/factorio { releaseType = "headless"; experimental = true; };
+
   factorio-demo = callPackage ../games/factorio { releaseType = "demo"; };
 
   factorio-mods = callPackage ../games/factorio/mods.nix { };
