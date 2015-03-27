From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] haskell-zlib: fix build by disabling the test suite
Date: Fri, 27 Mar 2015 20:06:21 +0000
Message-ID: <7037.patch.51c905873123@nixpkgs.nixlore.dev>
In-Reply-To: <7037@nixpkgs.nixlore.dev>
References: <7037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7037/commits/51c90587312325aec43a331ac41995dccd419301
X-GitHub-Login: peti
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
