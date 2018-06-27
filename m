From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] dhall: add bash completion
Date: Wed, 27 Jun 2018 15:15:38 +0000
Message-ID: <42657.patch.2bbbb2a0269f@nixpkgs.nixlore.dev>
In-Reply-To: <42657@nixpkgs.nixlore.dev>
References: <42657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42657/commits/2bbbb2a0269fc7e9f4eb3fb707992be666127d77
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 7186b87f82de..5a718bc0e1e1 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1062,11 +1062,15 @@ self: super: {
     strictDeps = true;
   });
 
+  dhall = generateOptparseApplicativeCompletions ["dhall" "dhall-format" "dhall-hash"] super.dhall;
+
   # dhall-json requires a very particular dhall version
-  dhall-json_1_2_1 = super.dhall-json_1_2_1.override { dhall = self.dhall_1_15_0; };
+  dhall-json_1_2_1 = generateOptparseApplicativeCompletions ["dhall-to-json" "dhall-to-yaml"] (
+    super.dhall-json_1_2_1.override { dhall = self.dhall_1_15_0; });
 
   # dhall-nix requires a very particular dhall version
-  dhall-nix = super.dhall-nix.override { dhall = self.dhall_1_15_0; };
+  dhall-nix = generateOptparseApplicativeCompletions ["dhall-to-nix"] (
+    super.dhall-nix.override { dhall = self.dhall_1_15_0; });
 
   # https://github.com/fpco/streaming-commons/issues/49
   streaming-commons = dontCheck super.streaming-commons;
