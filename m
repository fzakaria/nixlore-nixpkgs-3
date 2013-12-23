From: "Emil Rangden" <emil.rangden@chas.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] make ioStreams build on platform for ghc 742
Date: Mon, 23 Dec 2013 13:11:16 +0000
Message-ID: <1402.patch.2df8b571b885@nixpkgs.nixlore.dev>
In-Reply-To: <1402@nixpkgs.nixlore.dev>
References: <1402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1402/commits/2df8b571b885c1042fa585ca226f148a1fb4bae4
X-GitHub-Login: monocell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index b4ef3e31553e..91c8f1078a28 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -1391,7 +1391,9 @@ let result = let callPackage = x : y : modifyPrio (newScope result.finalReturn x
 
   ioStorage = callPackage ../development/libraries/haskell/io-storage {};
 
-  ioStreams = callPackage ../development/libraries/haskell/io-streams {};
+  ioStreams = callPackage ../development/libraries/haskell/io-streams {
+    network = self.network_2_4_2_1;
+  };
 
   iproute = callPackage ../development/libraries/haskell/iproute {};
 
