From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests: use hostPlatform.system instead of builtins.currentSystem
Date: Fri, 09 Nov 2018 14:44:48 +0000
Message-ID: <50028.patch.0bc48db72c6e@nixpkgs.nixlore.dev>
In-Reply-To: <50028@nixpkgs.nixlore.dev>
References: <50028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50028/commits/0bc48db72c6e885c0ba2fee5da0419feb3eaaffd
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f3e400816da6..b57847decb32 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5,7 +5,7 @@
  * to merges. Please use the full-text search of your editor. ;)
  * Hint: ### starts category names.
  */
-{ lib, noSysDirs, config}:
+{ lib, noSysDirs, config }:
 self: pkgs:
 
 with pkgs;
@@ -75,8 +75,7 @@ with pkgs;
 
   nixosTests =
     let
-      # TODO(Ericson2314,ekleog): Check this will work correctly with cross-
-      system = builtins.currentSystem;
+      system = hostPlatform.system;
       rawTests = (import ../../nixos/release.nix {
         nixpkgs = pkgs;
       }).tests;
