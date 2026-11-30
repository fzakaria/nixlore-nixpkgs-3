From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] cvc5: add updateScript
Date: Mon, 30 Nov 2026 18:24:42 +0000
Message-ID: <595697.patch.34d1feb70f95@nixpkgs.nixlore.dev>
In-Reply-To: <595697@nixpkgs.nixlore.dev>
References: <595697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595697/commits/34d1feb70f959929844398311f486bf3a547d879
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130182442.Itqsp3-ZCr3S4jxxHcYb656OjMkzYEpzOtS5FAcTC14@z>

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/cv/cvc5/package.nix       |  9 +++++++++
 pkgs/by-name/cv/cvc5/update-cadical.sh | 16 ++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100755 pkgs/by-name/cv/cvc5/update-cadical.sh

diff --git a/pkgs/by-name/cv/cvc5/package.nix b/pkgs/by-name/cv/cvc5/package.nix
index e1fd2539f4b4..19b4bf870d73 100644
--- a/pkgs/by-name/cv/cvc5/package.nix
+++ b/pkgs/by-name/cv/cvc5/package.nix
@@ -14,6 +14,8 @@
   boost,
   jdk,
   libpoly,
+  nix-update-script,
+  _experimental-update-script-combinators,
 
   javaBindings ? false,
 }:
@@ -67,6 +69,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  passthru.updateScript = _experimental-update-script-combinators.sequence [
+    (nix-update-script {
+      extraArgs = [ "--version-regex=^cvc5-([0-9.]+)$" ];
+    })
+    ./update-cadical.sh
+  ];
+
   meta = {
     description = "High-performance theorem prover and SMT solver";
     mainProgram = "cvc5";
diff --git a/pkgs/by-name/cv/cvc5/update-cadical.sh b/pkgs/by-name/cv/cvc5/update-cadical.sh
new file mode 100755
index 000000000000..6d2cdca015ed
--- /dev/null
+++ b/pkgs/by-name/cv/cvc5/update-cadical.sh
@@ -0,0 +1,16 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p gnused nix
+
+set -euo pipefail
+
+package=$(dirname "$0")/package.nix
+src=$(nix-build --no-out-link -A cvc5.src)
+
+cadical=$(grep 'set(CaDiCaL_VERSION "rel-' "$src/cmake/FindCaDiCaL.cmake" | cut -d '"' -f 2 | cut -d - -f 2)
+
+if ! nix-instantiate --eval --argstr version "$cadical" \
+  -E '{ version }: with import ./. { }; (cadical.override { inherit version; }).src.outputHash' >/dev/null; then
+  echo "cvc5 needs cadical $cadical, which nixpkgs does not have" >&2
+  exit 1
+fi
+sed -i "/cadical.override/s/[0-9][0-9.]*/$cadical/" "$package"
