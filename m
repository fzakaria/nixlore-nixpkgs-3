From: "Eduard Bachmakov" <e.bachmakov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qtcreator: move to qt5 in preparation for 3.3
Date: Thu, 01 Jan 2015 23:43:37 +0000
Message-ID: <5524.patch.deba3c03eeba@nixpkgs.nixlore.dev>
In-Reply-To: <5524@nixpkgs.nixlore.dev>
References: <5524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5524/commits/deba3c03eebae9d3c3808b974fee599d28f55678
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c7813320b14d..e1bad3e4661d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6747,7 +6747,7 @@ let
   };
 
   qtcreator = callPackage ../development/qtcreator {
-    qtLib = qt48.override { developerBuild = true; };
+    qtLib = qt5.override { developerBuild = true; };
   };
 
   qtkeychain = callPackage ../development/libraries/qtkeychain { };
