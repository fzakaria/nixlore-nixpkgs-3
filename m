From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] Remove qt55 hack
Date: Fri, 18 Dec 2015 08:20:55 +0000
Message-ID: <11804.patch.f7cd0f256d31@nixpkgs.nixlore.dev>
In-Reply-To: <11804@nixpkgs.nixlore.dev>
References: <11804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11804/commits/f7cd0f256d31c5d57bd2f166c5c132d26529b390
X-GitHub-Login: AveryLychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d452dd884626..1c51e60fcc65 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8000,8 +8000,7 @@ let
   };
 
   qt54 = recurseIntoAttrs (callPackage ../development/libraries/qt-5/5.4 {});
-  qt55 = lib.mapAttrs (_n: pkg: if lib.isDerivation pkg then lowPrio pkg else pkg)
-    (recurseIntoAttrs (import ../development/libraries/qt-5/5.5 { inherit pkgs; }));
+  qt55 = import ../development/libraries/qt-5/5.5 { inherit pkgs; };
 
 
   qt5 = qt54;
