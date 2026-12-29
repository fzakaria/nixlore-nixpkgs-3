From: "sebsgent" <sebsgent@seberm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitcoin: 32.1 -> 32.2
Date: Tue, 29 Dec 2026 11:47:37 +0000
Message-ID: <608898.patch.cab131987759@nixpkgs.nixlore.dev>
In-Reply-To: <608898@nixpkgs.nixlore.dev>
References: <608898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608898/commits/cab131987759d23adf88e8c412ccfff1a2bc0a2e
X-GitHub-Login: sebsgent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/bitcoin/bitcoin/releases/tag/v32.2

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/bi/bitcoin/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/bi/bitcoin/package.nix b/pkgs/by-name/bi/bitcoin/package.nix
index a371b6df61d9..c5ad461b759c 100644
--- a/pkgs/by-name/bi/bitcoin/package.nix
+++ b/pkgs/by-name/bi/bitcoin/package.nix
@@ -27,9 +27,9 @@
   # The list can be found at https://github.com/bitcoin-core/guix.sigs/tree/main/builder-keys
   builderKeys ? [
     "152812300785C96444D3334D17565732E08E5E41" # achow101.gpg
-    # "9EDAFF80E080659604F4A76B2EBB056FD847F8A7" # Emzy.gpg (not signed 32.1)
-    # "D1DBF2C4B96F2DEBF4C16654410108112E7EA81F" # hebasto.gpg (not signed 32.1)
-    # "71A3B16735405025D447E8F274810B012346C9A6" # laanwj.gpg (not signed 32.1)
+    "9EDAFF80E080659604F4A76B2EBB056FD847F8A7" # Emzy.gpg
+    "D1DBF2C4B96F2DEBF4C16654410108112E7EA81F" # hebasto.gpg
+    # "71A3B16735405025D447E8F274810B012346C9A6" # laanwj.gpg (not signed 32.2)
     "67AA5B46E7AF78053167FE343B8F814A784218F8" # willcl-ark.gpg
   ],
 }:
@@ -46,14 +46,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = if withGui then "bitcoin" else "bitcoind";
-  version = "32.1";
+  version = "32.2";
 
   src = fetchurl {
     urls = [
       "https://bitcoincore.org/bin/bitcoin-core-${finalAttrs.version}/bitcoin-${finalAttrs.version}.tar.gz"
     ];
     # hash retrieved from signed SHA256SUMS
-    sha256 = "a5f2f61e32cf7f790641c9ec306a3c88ca7b5a556946956b1f35ffd7e27813f9";
+    sha256 = "690b67bddadc5e86f12b375b23524f55d33608d39278d0d0e5391af59d19bc6b";
   };
 
   nativeBuildInputs = [
@@ -91,18 +91,18 @@ stdenv.mkDerivation (finalAttrs: {
       publicKeys = fetchFromGitHub {
         owner = "bitcoin-core";
         repo = "guix.sigs";
-        rev = "d48edd96db3740c2073545cfb4010d47c3df7f50";
-        sha256 = "sha256-uMxAatrLXezDkzsthLrrPlAy8Mx8lM7L477CbmEMUM8=";
+        rev = "66a61b7eea6236fd3d38ee76cde3216771c8233c";
+        sha256 = "sha256-FqEqEBXV1bCwAjc9GXBMz89NRkvF5nP5peTJMLGvK7Y=";
       };
 
       checksums = fetchurl {
         url = "https://bitcoincore.org/bin/bitcoin-core-${finalAttrs.version}/SHA256SUMS";
-        hash = "sha256-jv4kLpn+hdlvalZKFOQermq5A3NvBzKvTWwAvx2SU00=";
+        hash = "sha256-Zc0RKdh17/zT2kTBbDGSaKP2HPhA8v9Rerbywf6XC44=";
       };
 
       signatures = fetchurl {
         url = "https://bitcoincore.org/bin/bitcoin-core-${finalAttrs.version}/SHA256SUMS.asc";
-        hash = "sha256-pp0otABWlxt7TlqgKhUR7d4uEoh5YfAvhr0Zf1+ca68=";
+        hash = "sha256-AXGsgyCuTpHvonuKnjDdDh5TmEQJ7CFhhH3vqxtXWto=";
       };
 
       verifyBuilderKeys =
