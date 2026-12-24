From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] fetchPnpmDeps: pass fetcherVersion as env var
Date: Thu, 24 Dec 2026 15:58:59 +0000
Message-ID: <606962.patch.33bbba848f60@nixpkgs.nixlore.dev>
In-Reply-To: <606962@nixpkgs.nixlore.dev>
References: <606962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606962/commits/33bbba848f609adc1a237e24e4fc3a75fd6773a5
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224155859.cypnFY5xNwg6JanTBIYcwVkPZ4qUVUHsHI2S-0dolvw@z>

This value can now be consumed by tools such as pnpm-fixup-state-db to
apply workarounds/fixups depending on the version

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit d445ceb9c375f8cfa4b5060d475a70cb04d99c66)
---
 pkgs/build-support/node/fetch-pnpm-deps/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
index 7f8b7859ba29..40537a0f90f5 100644
--- a/pkgs/build-support/node/fetch-pnpm-deps/default.nix
+++ b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
@@ -94,6 +94,11 @@ in
           impureEnvVars =
             lib.fetchers.proxyImpureEnvVars ++ [ "NIX_NPM_REGISTRY" ] ++ args.impureEnvVars or [ ];
 
+          env = {
+            NIXPKGS_PNPM_FETCHER_VERSION = fetcherVersion;
+          }
+          // args.env or { };
+
           installPhase = ''
             runHook preInstall
 
@@ -115,6 +120,7 @@ in
 
             pushd "$HOME"
             pnpmVersion=$(pnpm --version)
+            export NIXPKGS_PNPM_VERSION="$pnpmVersion"
 
             if versionAtLeast "$pnpmVersion" "11"; then
               # pnpm 11 uses a different mechanism to manage package manager versions
@@ -139,7 +145,7 @@ in
             # Run any additional pnpm configuration commands that users provide.
             ${prePnpmInstall}
 
-            if [[ ${toString fetcherVersion} -ge 5 ]]; then
+            if [[ "$NIXPKGS_PNPM_FETCHER_VERSION" -ge 5 ]]; then
               # The virtual store is a derived installation artifact. Keep it
               # outside the content-addressable store archived by this fetcher.
               virtualStorePath=$(mktemp -d)
@@ -174,7 +180,7 @@ in
                 "''${installFlagsArray[@]}"
 
             # Record the fetcherVersion in the output for introspection.
-            echo ${toString fetcherVersion} > $out/.fetcher-version
+            echo "$NIXPKGS_PNPM_FETCHER_VERSION" > $out/.fetcher-version
 
             runHook postInstall
           '';
@@ -193,7 +199,7 @@ in
               # Dump the SQLite database to a SQL text file for reproducibility.
               # SQLite's binary format is non-deterministic (version-valid-for number, etc),
               # so we store the logical contents as SQL statements and reconstruct during build.
-              if [[ ${toString fetcherVersion} -ge 4 ]]; then
+              if [[ "$NIXPKGS_PNPM_FETCHER_VERSION" -ge 4 ]]; then
                 sqlite3 "$storePath/v11/index.db" .dump > "$storePath/v11/index.db.sql"
                 rm "$storePath/v11/index.db"
                 ${lib.optionalString (lib.versionAtLeast sqlite.version "3.53.0") ''
