From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] Add LTS Haskell 5.11.
Date: Tue, 05 May 2015 10:08:11 +0000
Message-ID: <7701.patch.a68e670346e5@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701/commits/a68e670346e592c91cf1dd4a60b5dd2ef4a8d16e
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-packages.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 31a01e354b9f..ce8e68b5b770 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -377,7 +377,10 @@ rec {
     lts-5_10 = packages.ghc7103.override {
       packageSetConfig = callPackage ../development/haskell-modules/configuration-lts-5.10.nix { };
     };
-    lts-5 = packages.lts-5_10;
+    lts-5_11 = packages.ghc7103.override {
+      packageSetConfig = callPackage ../development/haskell-modules/configuration-lts-5.11.nix { };
+    };
+    lts-5 = packages.lts-5_11;
 
     lts = packages.lts-5;
   };
