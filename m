From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tigerbeetle: 0.18.1 -> 0.18.2
Date: Wed, 23 Dec 2026 23:42:50 +0000
Message-ID: <606703.patch.e5182ba99f98@nixpkgs.nixlore.dev>
In-Reply-To: <606703@nixpkgs.nixlore.dev>
References: <606703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606703/commits/e5182ba99f987f685e3f988a0898cd7ca066e6b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tigerbeetle/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ti/tigerbeetle/package.nix b/pkgs/by-name/ti/tigerbeetle/package.nix
index c5c529bc4e32..6acf3e1bf123 100644
--- a/pkgs/by-name/ti/tigerbeetle/package.nix
+++ b/pkgs/by-name/ti/tigerbeetle/package.nix
@@ -10,14 +10,14 @@ let
   platform =
     if stdenvNoCC.hostPlatform.isDarwin then "universal-macos" else stdenvNoCC.hostPlatform.system;
   hash = builtins.getAttr platform {
-    "universal-macos" = "sha256-hxihOi+u/eBV3v94q0X9coy0YreMp82cqxH6Fng8igs=";
-    "x86_64-linux" = "sha256-N2R2LQtsT5P7DidJDIsWyQoLrW7id8PC8zZ4BN86APk=";
-    "aarch64-linux" = "sha256-uQ18hACcjqLKDny63o1rlreZRY3Pp8njxGFFbbg/nXI=";
+    "universal-macos" = "sha256-jtQ6W6AugFKx90LQrFkXLMhutcRCx1Qf/4Yp+VQmgWo=";
+    "x86_64-linux" = "sha256-ljjJH8Ktv9ZRFPUonodCa47jDrEKgmSnRa9Megprdss=";
+    "aarch64-linux" = "sha256-kV6tms7VaTlRjlKHRUzcMJGwLA/vW1cSL9/ogJN8W2Y=";
   };
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "tigerbeetle";
-  version = "0.18.1";
+  version = "0.18.2";
 
   src = fetchzip {
     url = "https://github.com/tigerbeetle/tigerbeetle/releases/download/${finalAttrs.version}/tigerbeetle-${platform}.zip";
