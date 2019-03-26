From: "Aaron Lindsay" <aerialx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] fixup! msp430: include vendor headers with stdenv
Date: Tue, 26 Mar 2019 04:53:38 +0000
Message-ID: <58330.patch.c17cf32a3724@nixpkgs.nixlore.dev>
In-Reply-To: <58330@nixpkgs.nixlore.dev>
References: <58330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58330/commits/c17cf32a3724bf6c23cb3146acb639c414c8edd8
X-GitHub-Login: AerialX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 82726f8cac1b..b5d56d5c07f4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8376,8 +8376,8 @@ in
 
   msp430Newlib      = callPackage ../development/misc/msp430/newlib.nix { };
   msp430NewlibCross = callPackage ../development/misc/msp430/newlib.nix {
-    inherit (pkgs.buildPackages.xorg) lndir;
-    newlib = pkgs.newlibCross;
+    inherit (buildPackages.xorg) lndir;
+    newlib = newlibCross;
   };
 
   mspdebug = callPackage ../development/misc/msp430/mspdebug.nix { };
