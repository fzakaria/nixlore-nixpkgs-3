From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/45] haskellng.leksah: don't run tests
Date: Mon, 13 Apr 2015 09:07:59 +0000
Message-ID: <7357.patch.d362a6ebb4cc@nixpkgs.nixlore.dev>
In-Reply-To: <7357@nixpkgs.nixlore.dev>
References: <7357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7357/commits/d362a6ebb4cc8f3e0f2ac6aadf4802f8b24d0dac
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 4212b1ba278f..353acd3bfcba 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -716,6 +716,9 @@ self: super: {
 
   llvm-general = super.llvm-general.override { llvm-config = pkgs.llvmPackages_34.llvm; };
 
+  # Tries to run GUI in tests
+  leksah = dontCheck super.leksah;
+
 } // {
 
   # Not on Hackage.
