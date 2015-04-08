From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellng.llvm-general: fix build
Date: Wed, 08 Apr 2015 09:36:33 +0000
Message-ID: <7259.patch.f5186f6fbebe@nixpkgs.nixlore.dev>
In-Reply-To: <7259@nixpkgs.nixlore.dev>
References: <7259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7259/commits/f5186f6fbebe0c19dc56cf1e7bf702bd3a310e50
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e56da01c36e2..19c4a1270a29 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -717,6 +717,10 @@ self: super: {
   # Uses OpenGL in testing
   caramia = dontCheck super.caramia;
 
+  llvm-general = super.llvm-general.override {
+                   llvm-config = pkgs.llvmPackages_34.llvm;
+                 };
+
 } // {
 
   # Not on Hackage.
