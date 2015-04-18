From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/58] haskell-zlib: fix build by disabling the test suite
Date: Sat, 18 Apr 2015 20:32:47 +0000
Message-ID: <7451.patch.e504257894b5@nixpkgs.nixlore.dev>
In-Reply-To: <7451@nixpkgs.nixlore.dev>
References: <7451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7451/commits/e504257894b543de219430f3137175dc448200fd
X-GitHub-Login: Balletie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 6a1779dfe354..cb908dbb9627 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -794,4 +794,7 @@ self: super: {
     license = pkgs.stdenv.lib.licenses.bsd3;
   };
 
+  # Test suite won't compile against tasty 0.10.x.
+  zlib_0_6_0_0 = dontCheck super.zlib_0_6_0_0;
+
 }
