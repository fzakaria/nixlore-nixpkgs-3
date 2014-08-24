From: "Ganesh Sittampalam" <ganesh@earth.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update GHC 7.4.2 prefs to select network 2.3.0.13 network < 2.4 is needed for other libraries that are selected for GHC 7.4.2
Date: Sun, 24 Aug 2014 18:52:02 +0000
Message-ID: <3769.patch.6b2cb6e89dd6@nixpkgs.nixlore.dev>
In-Reply-To: <3769@nixpkgs.nixlore.dev>
References: <3769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3769/commits/6b2cb6e89dd665694ddd8f3655611ec9ce821d7f
X-GitHub-Login: hsenag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Conflicts:
	pkgs/top-level/haskell-defaults.nix
---
 pkgs/top-level/haskell-defaults.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/haskell-defaults.nix b/pkgs/top-level/haskell-defaults.nix
index 20f695a0d236..ee31132e0642 100644
--- a/pkgs/top-level/haskell-defaults.nix
+++ b/pkgs/top-level/haskell-defaults.nix
@@ -62,6 +62,7 @@
     hackageDb = super.hackageDb.override { Cabal = self.Cabal_1_16_0_3; };
     haddock = self.haddock_2_11_0;
     haskeline = super.haskeline.override { cabal = self.cabal.override { Cabal = self.Cabal_1_16_0_3; }; };
+    network = self.network_2_3_0_13;
     shelly = self.shelly_0_15_4_1;
   };
 
