From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/44] Split helperFunctions to simplify the identification with the extend function.
Date: Thu, 17 Mar 2016 21:36:01 +0000
Message-ID: <14000.patch.ff72cf185e0f@nixpkgs.nixlore.dev>
In-Reply-To: <14000@nixpkgs.nixlore.dev>
References: <14000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14000/commits/ff72cf185e0f0b5eaa5691f31574d16563a703d0
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index 8b499b96215d..58b2a75f0d25 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -113,14 +113,12 @@ let
   # function is very expensive!
   pkgsWithOverrides = overrider:
     let
-      # Helper functions that are exported through `pkgs'.
-      helperFunctions =
-        stdenvAdapters //
-        (import ../build-support/trivial-builders.nix { inherit lib; inherit (pkgs) stdenv; inherit (pkgs.xorg) lndir; });
-
       stdenvAdapters =
         import ../stdenv/adapters.nix pkgs;
 
+      trivialBuilders =
+        (import ../build-support/trivial-builders.nix { inherit lib; inherit (pkgs) stdenv; inherit (pkgs.xorg) lndir; });
+
       stdenvDefault = (import ./stdenv.nix topLevelArguments) {} pkgs;
 
       selfArgs = topLevelArguments // { inherit pkgsWithOverrides stdenvAdapters; };
@@ -128,7 +126,8 @@ let
 
       aliases = import ./aliases.nix self;
 
-      pkgs_3 = helperFunctions;
+      pkgs_2 = stdenvAdapters;
+      pkgs_3 = pkgs_2 // trivialBuilders;
       pkgs_4 = pkgs_3 // stdenvDefault;
       pkgs_5 = pkgs_4 // self;
       pkgs_6 = pkgs_5 // aliases;
