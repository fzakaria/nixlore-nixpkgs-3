From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensearch-dashboards: 3.9.0 -> 3.10.0
Date: Mon, 21 Dec 2026 15:45:04 +0000
Message-ID: <605587.patch.a8a944dbbbbf@nixpkgs.nixlore.dev>
In-Reply-To: <605587@nixpkgs.nixlore.dev>
References: <605587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605587/commits/a8a944dbbbbfd35005da2d15a497c5060229983a
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f531035c74784d1593ef17a9cf0003e7a2eba95c)
---
 pkgs/by-name/op/opensearch-dashboards/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opensearch-dashboards/package.nix b/pkgs/by-name/op/opensearch-dashboards/package.nix
index edb1a667e152..e10511ba5705 100644
--- a/pkgs/by-name/op/opensearch-dashboards/package.nix
+++ b/pkgs/by-name/op/opensearch-dashboards/package.nix
@@ -23,7 +23,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "opensearch-dashboards";
-  version = "3.9.0";
+  version = "3.10.0";
 
   src =
     finalAttrs.passthru.sources.${stdenv.hostPlatform.system}
@@ -52,11 +52,11 @@ stdenv.mkDerivation (finalAttrs: {
     sources = {
       "aarch64-linux" = fetchurl {
         url = "https://artifacts.opensearch.org/releases/bundle/opensearch-dashboards/${finalAttrs.version}/opensearch-dashboards-${finalAttrs.version}-linux-arm64.tar.gz";
-        hash = "sha256-9lC+Swdbc2gP4rvnEcv1hFj2mULxQynqJjzJOkTRd68=";
+        hash = "sha256-BBsLTS+ANBiANP8InkzNRq/3PH7D/3qde5VIFNS8io8=";
       };
       "x86_64-linux" = fetchurl {
         url = "https://artifacts.opensearch.org/releases/bundle/opensearch-dashboards/${finalAttrs.version}/opensearch-dashboards-${finalAttrs.version}-linux-x64.tar.gz";
-        hash = "sha256-qe4TsBbkPZflLqWWnk7a+nXHtkQm9IVGb8EBWC/s+sg=";
+        hash = "sha256-3QHxkRL8Q6WC0uZjlTX14P65Z6rH+uS34XcW7mVpAH4=";
       };
     };
     updateScript = writeShellScript "update-opensearch-dashboards" ''
