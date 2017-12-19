From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/38] haskell-cryptohash-sha256: jailbreak to fix build with recent tasty-quickcheck
Date: Tue, 19 Dec 2017 16:29:29 +0000
Message-ID: <32854.patch.a5d5d03a9790@nixpkgs.nixlore.dev>
In-Reply-To: <32854@nixpkgs.nixlore.dev>
References: <32854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32854/commits/a5d5d03a9790390cc7892ffeffb4188b28f97a38
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 50285f5c7691..0fa1e96db929 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -981,4 +981,7 @@ self: super: {
   # Needs QuickCheck >=2.4 && <2.10, which we don't have.
   edit-distance = doJailbreak super.edit-distance;
 
+  # Needs tasty-quickcheck ==0.8.*, which we don't have.
+  cryptohash-sha256 = doJailbreak super.cryptohash-sha256;
+
 }
