From: "Ryan Trinkle" <ryan.trinkle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/68] ...
Date: Thu, 25 Dec 2014 03:05:46 +0000
Message-ID: <5463.patch.00b108871df4@nixpkgs.nixlore.dev>
In-Reply-To: <5463@nixpkgs.nixlore.dev>
References: <5463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5463/commits/00b108871df4361645a9d34e1b808d08ca2b53ce
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-defaults.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/top-level/haskell-defaults.nix b/pkgs/top-level/haskell-defaults.nix
index fa71db6ae584..16879a174dd4 100644
--- a/pkgs/top-level/haskell-defaults.nix
+++ b/pkgs/top-level/haskell-defaults.nix
@@ -31,15 +31,8 @@
       extension = self: super: {
         noHaddock = true;
         hyperlinkSource = false;
-      };
-    };
-
-    # Temporary workaround for https://github.com/NixOS/nixpkgs/issues/3540
-    systemFileio = super.systemFileio.override {
-      cabal = super.cabal.override {
-        extension = self: super: {
-          doCheck = false;
-        };
+        # Temporary workaround for https://github.com/NixOS/nixpkgs/issues/3540
+        doCheck = false;
       };
     };
   });
