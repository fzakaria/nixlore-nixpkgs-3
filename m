From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] purescript: add bash completion
Date: Wed, 27 Jun 2018 15:15:39 +0000
Message-ID: <42657.patch.fde71718e89d@nixpkgs.nixlore.dev>
In-Reply-To: <42657@nixpkgs.nixlore.dev>
References: <42657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42657/commits/fde71718e89d322a8d1682d91c58c9a0f5f6800b
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 5a718bc0e1e1..2387a76031ed 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1072,6 +1072,8 @@ self: super: {
   dhall-nix = generateOptparseApplicativeCompletions ["dhall-to-nix"] (
     super.dhall-nix.override { dhall = self.dhall_1_15_0; });
 
+  purescript = generateOptparseApplicativeCompletions ["purs"] super.purescript;
+
   # https://github.com/fpco/streaming-commons/issues/49
   streaming-commons = dontCheck super.streaming-commons;
 
