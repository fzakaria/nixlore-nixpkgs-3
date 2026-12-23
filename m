From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trezor-suite: 26.11.2 -> 26.12.1
Date: Wed, 23 Dec 2026 06:32:24 +0000
Message-ID: <606292.patch.07f22ee2e55a@nixpkgs.nixlore.dev>
In-Reply-To: <606292@nixpkgs.nixlore.dev>
References: <606292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606292/commits/07f22ee2e55a33d9e82d7fdc4d197268ab753304
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trezor-suite/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/trezor-suite/package.nix b/pkgs/by-name/tr/trezor-suite/package.nix
index c47730caf26a..1abec866bc8f 100644
--- a/pkgs/by-name/tr/trezor-suite/package.nix
+++ b/pkgs/by-name/tr/trezor-suite/package.nix
@@ -10,15 +10,15 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "trezor-suite";
-  version = "26.11.2";
+  version = "26.12.1";
 
   src = fetchurl {
     url = "https://data.trezor.io/suite/releases/desktop/v${finalAttrs.version}/Trezor-Suite-${finalAttrs.version}-${finalAttrs.suffix}.AppImage";
     hash =
       {
         # curl -Lfs https://data.trezor.io/suite/releases/desktop/latest/latest-linux{-arm64,}.yml | grep sha512 | sed 's/: /-/'
-        aarch64-linux = "sha512-fI3joyc9gklUhugHi/YevkR5am9+EYWWFObjEwLtQi9bVq9bGySwXDc2zeZfJ1yGNL1UFFqZZgoPJNk7JouD+A==";
-        x86_64-linux = "sha512-w9IE1bj13g0hve9gC/ZbnhCBUaKSvRH/FL+OZqeLcgTLXB3z0yqBBkG9ENWiEsP1PJMaLD3j1ZCdzesRNoCFUQ==";
+        aarch64-linux = "sha512-6J1S+agbycYrltMed91Rd6MmSggJiRIuUArZSNfFetCG42pjkRixSWa4PeUnzOG7D3+e2Bn2OSg5Vjelly2SMg==";
+        x86_64-linux = "sha512-J5q4R7kc8+hGB0jfyCsngUUb8M194TYNuq6pd/MsiBQVG3fbK/NdeLpjwp/8xvywGwrmNDHE2Ff1HYX8m0RbDQ==";
       }
       .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
   };
