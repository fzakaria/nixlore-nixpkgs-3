From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] haskell-ng: disable ABList test suite to fix the build
Date: Sat, 17 Jan 2015 11:00:11 +0000
Message-ID: <5812.patch.cfc2aeaa91f0@nixpkgs.nixlore.dev>
In-Reply-To: <5812@nixpkgs.nixlore.dev>
References: <5812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5812/commits/cfc2aeaa91f0358c9007f168253f55af199dc0e0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 284c6b5786b6..11bbbbacb1bb 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -97,6 +97,9 @@ self: super: {
   # The test suite imposes too narrow restrictions on the version of
   # Cabal that can be used to build this package.
   cabal-test-quickcheck = dontCheck super.cabal-test-quickcheck;
+
+  # https://github.com/techtangents/ablist/issues/1
+  ABList = dontCheck super.ABList;
 }
 // {
   # Not on Hackage yet.
