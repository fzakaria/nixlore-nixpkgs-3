From: "Nicola Squartini" <tensor5@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitbox: add update script
Date: Wed, 23 Dec 2026 19:56:29 +0000
Message-ID: <606596.patch.b6629718ce82@nixpkgs.nixlore.dev>
In-Reply-To: <606596@nixpkgs.nixlore.dev>
References: <606596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606596/commits/b6629718ce8208b917dd74a4bcfaf4821a1246fa
X-GitHub-Login: tensor5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update bitbox and the web frontend’s npmDepsHash with nix-update, then
bump breez-sdk-spark to the version pinned in upstream’s go.mod.
---
 pkgs/by-name/bi/bitbox/package.nix | 20 +++++++++++++-------
 pkgs/by-name/bi/bitbox/update.sh   | 26 ++++++++++++++++++++++++++
 2 files changed, 39 insertions(+), 7 deletions(-)
 create mode 100755 pkgs/by-name/bi/bitbox/update.sh

diff --git a/pkgs/by-name/bi/bitbox/package.nix b/pkgs/by-name/bi/bitbox/package.nix
index d59ae5cff635..2c9d72036684 100644
--- a/pkgs/by-name/bi/bitbox/package.nix
+++ b/pkgs/by-name/bi/bitbox/package.nix
@@ -47,13 +47,19 @@ stdenv.mkDerivation rec {
 
   dontConfigure = true;
 
-  passthru.web = buildNpmPackage {
-    pname = "bitbox-web";
-    inherit version;
-    inherit src;
-    sourceRoot = "${src.name}/frontends/web";
-    npmDepsHash = "sha256-OPIlmPvlt2Ellxiin5VKl2SqGQB5mwd7euEL+zkIS60=";
-    installPhase = "cp -r build $out";
+  passthru = {
+    inherit breez-sdk-spark;
+
+    web = buildNpmPackage {
+      pname = "bitbox-web";
+      inherit version;
+      inherit src;
+      sourceRoot = "${src.name}/frontends/web";
+      npmDepsHash = "sha256-OPIlmPvlt2Ellxiin5VKl2SqGQB5mwd7euEL+zkIS60=";
+      installPhase = "cp -r build $out";
+    };
+
+    updateScript = ./update.sh;
   };
 
   buildPhase = ''
diff --git a/pkgs/by-name/bi/bitbox/update.sh b/pkgs/by-name/bi/bitbox/update.sh
new file mode 100755
index 000000000000..b7da4998ffd0
--- /dev/null
+++ b/pkgs/by-name/bi/bitbox/update.sh
@@ -0,0 +1,26 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=./. -i bash -p bash cacert curl gawk gnugrep nix nix-update
+
+set -euo pipefail
+
+# Update BitBox itself, together with the npmDepsHash of the web frontend.
+nix-update bitbox --subpackage web
+
+version=$(nix-instantiate --eval --raw -A bitbox.version)
+
+# breez-sdk-spark must match the Go bindings version pinned in BitBox's go.mod.
+breezVersion=$(
+  curl -fsSL "https://raw.githubusercontent.com/BitBoxSwiss/bitbox-wallet-app/v${version}/go.mod" |
+    awk '$1 == "github.com/breez/breez-sdk-spark-go" { sub(/^v/, "", $2); print $2 }'
+)
+
+if [[ -z "$breezVersion" ]]; then
+  echo "could not find breez-sdk-spark-go in go.mod of bitbox v${version}" >&2
+  exit 1
+fi
+
+currentBreezVersion=$(nix-instantiate --eval --raw -A bitbox.breez-sdk-spark.version)
+
+if [[ "$breezVersion" != "$currentBreezVersion" ]]; then
+  nix-update bitbox.breez-sdk-spark --version "$breezVersion"
+fi
