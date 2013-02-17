From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] all-packages.nix: comment-out obsolete bison versions 2.3, 2.4, and 2.5
Date: Sun, 17 Feb 2013 22:56:48 +0000
Message-ID: <321.patch.dccfb866dace@nixpkgs.nixlore.dev>
In-Reply-To: <321@nixpkgs.nixlore.dev>
References: <321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321/commits/dccfb866daceb22b2b3d10202cfec8e8d7f59fd8
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a reasonable grace period, these packages should be removed.
---
 pkgs/top-level/all-packages.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8b4c5f62e541..1b9d81562724 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2871,11 +2871,12 @@ let
 
   bison1875 = callPackage ../development/tools/parsing/bison/bison-1.875.nix { };
 
-  bison23 = callPackage ../development/tools/parsing/bison/bison-2.3.nix { };
-
-  bison24 = callPackage ../development/tools/parsing/bison/bison-2.4.nix { };
-
-  bison25 = callPackage ../development/tools/parsing/bison/bison-2.5.nix { };
+  # These attributes are unused and should be removed as well as the
+  # corresponding nix files:
+  #
+  # bison23 = callPackage ../development/tools/parsing/bison/bison-2.3.nix { };
+  # bison24 = callPackage ../development/tools/parsing/bison/bison-2.4.nix { };
+  # bison25 = callPackage ../development/tools/parsing/bison/bison-2.5.nix { };
 
   bison26 = callPackage ../development/tools/parsing/bison/bison-2.6.nix { };
 
