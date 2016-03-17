From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/44] In top-level/default.nix, rename self to allPackages.
Date: Thu, 17 Mar 2016 21:36:05 +0000
Message-ID: <14000.patch.a190baa4791d@nixpkgs.nixlore.dev>
In-Reply-To: <14000@nixpkgs.nixlore.dev>
References: <14000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14000/commits/a190baa4791d4b29bfe51f2e21894454940d480c
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index 6370bf57e139..36f0ce0ab3b0 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -123,9 +123,9 @@ let
 
       stdenvDefault = (import ./stdenv.nix topLevelArguments) {} pkgs;
 
-      selfArgs = topLevelArguments // { inherit pkgsWithOverrides; };
-      self =
-        let res = import ./all-packages.nix selfArgs res pkgs;
+      allPackagesArgs = topLevelArguments // { inherit pkgsWithOverrides; };
+      allPackages =
+        let res = import ./all-packages.nix allPackagesArgs res pkgs;
         in res;
 
       aliases = super: import ./aliases.nix super;
@@ -133,7 +133,7 @@ let
       pkgs_2 = stdenvAdapters;
       pkgs_3 = pkgs_2 // trivialBuilders;
       pkgs_4 = pkgs_3 // stdenvDefault;
-      pkgs_5 = pkgs_4 // self;
+      pkgs_5 = pkgs_4 // allPackages;
       pkgs_6 = pkgs_5 // aliases pkgs_5;
 
       pkgs_7 = pkgs_6 // overrider pkgs pkgs_6;
