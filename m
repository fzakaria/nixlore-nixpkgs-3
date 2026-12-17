From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensearch: add updateScript
Date: Thu, 17 Dec 2026 17:56:48 +0000
Message-ID: <603866.patch.d3c28cfdae0d@nixpkgs.nixlore.dev>
In-Reply-To: <603866@nixpkgs.nixlore.dev>
References: <603866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603866/commits/d3c28cfdae0d1d44aa4d7a7e7d79f46a06d7f681
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a `passthru.updateScript` to the `opensearch` package,
similar to how `opensearch-dashboards` discovers new updates via
@r-ryantm.

It's worth noting that `opensearch` only supports `x86_64-linux`
binaries, so this Nix derivation will only update for that platform.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/op/opensearch/package.nix | 26 +++++++++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opensearch/package.nix b/pkgs/by-name/op/opensearch/package.nix
index a9a06da64dad..8da38c1596a1 100644
--- a/pkgs/by-name/op/opensearch/package.nix
+++ b/pkgs/by-name/op/opensearch/package.nix
@@ -8,6 +8,12 @@
   nixosTests,
   stdenv,
   stdenvNoCC,
+
+  # updateScript
+  writeShellScript,
+  curl,
+  common-updater-scripts,
+  jq,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -55,7 +61,25 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.tests = nixosTests.opensearch;
+  passthru = {
+    updateScript = writeShellScript "update-opensearch" ''
+      set -o errexit
+      export PATH="${
+        lib.makeBinPath [
+          curl
+          jq
+          common-updater-scripts
+        ]
+      }"
+      NEW_VERSION="$(curl -s "https://api.github.com/repos/opensearch-project/OpenSearch/tags" | jq -r '.[0].name')"
+      if [[ "${finalAttrs.version}" = "$NEW_VERSION" ]]; then
+          echo "No update available."
+          exit 0
+      fi
+      update-source-version "opensearch" "$NEW_VERSION" --ignore-same-version
+    '';
+    tests = nixosTests.opensearch;
+  };
 
   meta = {
     description = "Open Source, Distributed, RESTful Search Engine";
