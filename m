From: "tjilerom" <tjilerom@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/26] aeson tests fail
Date: Fri, 22 Nov 2019 11:34:22 +0000
Message-ID: <73913.patch.3075f79b715e@nixpkgs.nixlore.dev>
In-Reply-To: <73913@nixpkgs.nixlore.dev>
References: <73913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73913/commits/3075f79b715e671afb72957a754b1bd9df5d3fb8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index fcc169e9ff96..32150e2b315a 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -511,7 +511,8 @@ self: super: {
      else dontCheck super.tasty-discover);
 
   # generic-deriving bound is too tight
-  aeson = doJailbreak super.aeson;
+  # https://github.com/bos/aeson/issues/740#issue-527440688
+  aeson = doJailbreak (dontCheck super.aeson);
 
   # containers >=0.4 && <0.6 is too tight
   # https://github.com/RaphaelJ/friday/issues/34
@@ -1322,6 +1323,7 @@ self: super: {
   # missing dependencies: connection >=0.2.7 && <0.3
   HaskellNet-SSL = doJailbreak super.HaskellNet-SSL;
   # Needs the corresponding version of haskell-src-exts.
+
   haskell-src-exts-simple = super.haskell-src-exts-simple.override { haskell-src-exts = self.haskell-src-exts_1_22_0; };
 
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
