From: "Oliver Charles" <ollie@ocharles.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.digestiveFunctorsAeson: Correct dependencies
Date: Thu, 13 Feb 2014 17:04:08 +0000
Message-ID: <1740.patch.f508ff8793fc@nixpkgs.nixlore.dev>
In-Reply-To: <1740@nixpkgs.nixlore.dev>
References: <1740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1740/commits/f508ff8793fcb90b21424d3fbf9e0faf248b3ef8
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-packages.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 37ea026db96d..9e157dc55fe8 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -952,7 +952,10 @@ let result = let callPackage = x : y : modifyPrio (newScope result.finalReturn x
 
   digestiveFunctors = callPackage ../development/libraries/haskell/digestive-functors {};
 
-  digestiveFunctorsAeson = callPackage ../development/libraries/haskell/digestive-functors-aeson {};
+  digestiveFunctorsAeson = callPackage ../development/libraries/haskell/digestive-functors-aeson {
+    aeson = self.aeson_0_7_0_1;
+    lens = self.lens_4_0_3;
+  };
 
   digestiveFunctorsHeist = callPackage ../development/libraries/haskell/digestive-functors-heist {};
 
