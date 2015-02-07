From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] haskell-hsc3-server: mark as broken
Date: Sat, 07 Feb 2015 19:30:16 +0000
Message-ID: <6220.patch.4b2433f15650@nixpkgs.nixlore.dev>
In-Reply-To: <6220@nixpkgs.nixlore.dev>
References: <6220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6220/commits/4b2433f156508c8b061599bf5e794e83ab44871e
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest version fails to build.
---
 pkgs/development/libraries/haskell/hsc3-server/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/haskell/hsc3-server/default.nix b/pkgs/development/libraries/haskell/hsc3-server/default.nix
index 31f59ed87413..c8e78e4e7ea1 100644
--- a/pkgs/development/libraries/haskell/hsc3-server/default.nix
+++ b/pkgs/development/libraries/haskell/hsc3-server/default.nix
@@ -26,5 +26,7 @@ cabal.mkDerivation (self: {
     description = "SuperCollider server resource management and synchronization";
     license = "GPL";
     platforms = self.ghc.meta.platforms;
+    hydraPlatforms = self.stdenv.lib.platforms.none;
+    broken = true;
   };
 })
