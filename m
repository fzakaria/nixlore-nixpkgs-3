From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] haskell-ng: jailbreak AbortT-transformers to fix the build
Date: Sat, 17 Jan 2015 11:00:12 +0000
Message-ID: <5812.patch.4cd9c8c3aec2@nixpkgs.nixlore.dev>
In-Reply-To: <5812@nixpkgs.nixlore.dev>
References: <5812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5812/commits/4cd9c8c3aec2ab108c15d9281bd67699535582c8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 11bbbbacb1bb..1b54e8690332 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -100,6 +100,10 @@ self: super: {
 
   # https://github.com/techtangents/ablist/issues/1
   ABList = dontCheck super.ABList;
+
+  # https://github.com/gcross/AbortT-transformers/issues/1
+  AbortT-transformers = doJailbreak super.AbortT-transformers;
+
 }
 // {
   # Not on Hackage yet.
