From: "kaynetik" <aleksandar@nesovic.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] anomaly-hex: simplify self-update
Date: Tue, 01 Dec 2026 06:37:40 +0000
Message-ID: <595970.patch.da138060a4dd@nixpkgs.nixlore.dev>
In-Reply-To: <595970@nixpkgs.nixlore.dev>
References: <595970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595970/commits/da138060a4dddfb11b2794ee17cc0e96eb61131b
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removes `_experimental-update-script-combinators` and enables
nix-update to prefetch for linux without darwin builder.

Signed-off-by: kaynetik <aleksandar@nesovic.dev>
---
 pkgs/by-name/an/anomaly-hex/package.nix | 40 +++++++------------------
 1 file changed, 11 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/an/anomaly-hex/package.nix b/pkgs/by-name/an/anomaly-hex/package.nix
index c01299b6f4a7..b1360d3c3f20 100644
--- a/pkgs/by-name/an/anomaly-hex/package.nix
+++ b/pkgs/by-name/an/anomaly-hex/package.nix
@@ -37,11 +37,7 @@
   libxcursor,
   libxrandr,
   libxi,
-  writeShellScript,
-  nix,
-  common-updater-scripts,
   nix-update-script,
-  _experimental-update-script-combinators,
 }:
 
 let
@@ -56,30 +52,16 @@ let
     ];
   };
 
-  # nix-update builds src for the system it evaluates, and a Darwin fetchurl
-  # derivation cannot be built on a Linux builder. Prefetch the zip here and
-  # write its hash in directly.
-  updateScript = _experimental-update-script-combinators.sequence [
-    (nix-update-script {
-      extraArgs = [
-        "--system"
-        "x86_64-linux"
-      ];
-    })
-    (writeShellScript "update-anomaly-hex-darwin" ''
-      set -euo pipefail
-      export PATH=${
-        lib.makeBinPath [
-          nix
-          common-updater-scripts
-        ]
-      }:$PATH
-      attr="''${UPDATE_NIX_ATTR_PATH:-anomaly-hex}"
-      version=$(nix-instantiate --system x86_64-linux --eval --strict -A "$attr.version" | tr -d '"')
-      hash=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url "https://github.com/anomalyco/hex/releases/download/v$version/hex-$version-macos-arm64.zip")")
-      update-source-version "$attr" "$version" "$hash" --system=aarch64-darwin --ignore-same-version
-    '')
-  ];
+  # Run from Linux. The darwin subpackage is evaluated for the same system, so
+  # nix-update can prefetch its zip without a Darwin builder.
+  updateScript = nix-update-script {
+    extraArgs = [
+      "--system"
+      "x86_64-linux"
+      "--subpackage"
+      "darwin"
+    ];
+  };
 
   meta = {
     description = "Local-first voice dictation";
@@ -251,7 +233,7 @@ let
         --set ALSA_PLUGIN_DIR ${alsaPlugins}
     '';
 
-    passthru = { inherit updateScript; };
+    passthru = { inherit updateScript darwin; };
 
     inherit meta;
   };
