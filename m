From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/44] Under applyGlobalOverrides, inline mkOverrides in overrides.
Date: Thu, 17 Mar 2016 21:35:40 +0000
Message-ID: <14000.patch.a8374f2168e4@nixpkgs.nixlore.dev>
In-Reply-To: <14000@nixpkgs.nixlore.dev>
References: <14000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14000/commits/a8374f2168e4ad6dda41ae6457feac69614e271b
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eb30c460d475..5f27f94b44c9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -111,9 +111,7 @@ let
   # function is very expensive!
   applyGlobalOverrides = pkgsOrig: overrider:
     let
-      mkOverrides = pkgs: overrides: overrides // stdenvOverrides pkgs;
-
-      overrides = mkOverrides pkgsOrig (overrider pkgs pkgsOrig);
+      overrides = overrider pkgs pkgsOrig // stdenvOverrides pkgsOrig;
 
       # The overriden, final packages.
       pkgs = pkgsFun pkgs overrides;
