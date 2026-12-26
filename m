From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bencher-cli: 0.6.19 -> 0.6.23
Date: Sat, 26 Dec 2026 12:03:26 +0000
Message-ID: <607611.patch.a8429c796ccc@nixpkgs.nixlore.dev>
In-Reply-To: <607611@nixpkgs.nixlore.dev>
References: <607611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607611/commits/a8429c796cccfb9339f10126837eb63b846ba8f8
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/be/bencher-cli/package.nix | 32 +++++++++++++++----------
 1 file changed, 20 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/be/bencher-cli/package.nix b/pkgs/by-name/be/bencher-cli/package.nix
index e513f419a037..5902a2bebb2e 100644
--- a/pkgs/by-name/be/bencher-cli/package.nix
+++ b/pkgs/by-name/be/bencher-cli/package.nix
@@ -5,23 +5,24 @@
   mold,
   pkg-config,
   aws-lc,
+  sqlite,
   nix-update-script,
   versionCheckHook,
   rustc,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bencher-cli";
-  version = "0.6.19";
+  version = "0.6.23";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "bencherdev";
     repo = "bencher";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-BpqTP4NBj9U2Sn50C7P3fVnZsAk16Vv0zp2jJrPQ/1I=";
+    hash = "sha256-vM3qQJ6jJdWNrXyaOT3AnyFD4FRFIUbhDYuHzPL1zEw=";
   };
 
-  cargoHash = "sha256-BnBT+XWRseltUhWW8kzwfzUPIM/VbPx1FQ7y7Rezz4o=";
+  cargoHash = "sha256-KFFe48gjoGSot6FBfNpnAUNZAhOsOpAufGoOT/fV23Q=";
 
   nativeBuildInputs = [
     pkg-config
@@ -32,6 +33,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     aws-lc
   ];
 
+  checkInputs = [ sqlite ];
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
@@ -44,15 +47,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postPatch = lib.optionalString finalAttrs.buildNoDefaultFeatures ''
     # Replaces the proprietary Rust files with empty files
     # This is just a safeguard, the build shouldn't touch these files anyways
-    echo "find . -path '*/plus/*' -type f ! -name Cargo.toml -exec truncate -s 0 {} +"
-    find . -path '*/plus/*' -type f ! -name Cargo.toml -exec truncate -s 0 {} +
+    # The originals are restored for the tests
+    find . -path '*/plus/*' -type f ! -name Cargo.toml -print0 > ../plus-files
+    tar --create --file=../plus.tar --null --files-from=../plus-files
+    xargs -0 truncate -s 0 < ../plus-files
+
+    # Avoid enabling "plus" on the CLI's crates in tests
+    substituteInPlace Cargo.toml \
+      --replace-fail \
+        'bencher_api_tests = { path = "lib/bencher_api_tests" }' \
+        'bencher_api_tests = { path = "lib/bencher_api_tests", default-features = false }'
+  '';
 
-    # The CLI's integration tests only exist with the "plus" feature, but their
-    # dev-dependency, bencher_api_tests, enables "plus" by default
-    substituteInPlace services/cli/Cargo.toml \
-      --replace-fail 'bencher_api_tests.workspace = true' ""
-    substituteInPlace services/cli/src/lib.rs \
-      --replace-fail $'#[cfg(test)]\nuse bencher_api_tests as _;' ""
+  preCheck = lib.optionalString finalAttrs.buildNoDefaultFeatures ''
+    tar --extract --touch --file=../plus.tar
   '';
 
   passthru.updateScript = nix-update-script { };
@@ -79,7 +87,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       as the Cargo feature "plus".
       Files in the plus directories are proprietary, while the other files
       are dual Apache-2.0/MIT licensed.
-      The Nix derivation does not compile the proprietary features.
+      The Nix derivation does not distribute the proprietary features.
     '';
     homepage = "https://bencher.dev";
     changelog = "https://github.com/bencherdev/bencher/releases/tag/v${finalAttrs.version}";
