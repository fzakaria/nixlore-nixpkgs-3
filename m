From: "zehuajun" <zehuajun@zehuajun.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitbutler: 0.22.3 -> 0.23.8
Date: Sat, 02 Jan 2027 15:48:30 +0000
Message-ID: <610662.patch.7b743a909c2f@nixpkgs.nixlore.dev>
In-Reply-To: <610662@nixpkgs.nixlore.dev>
References: <610662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610662/commits/7b743a909c2f8a06e7a75aef309d0b7443a37457
X-GitHub-Login: zehuajun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitbutler/package.nix | 57 +++++++++++++++++----------
 1 file changed, 37 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/gi/gitbutler/package.nix b/pkgs/by-name/gi/gitbutler/package.nix
index 2fa3e343f186..c74f847c1e71 100644
--- a/pkgs/by-name/gi/gitbutler/package.nix
+++ b/pkgs/by-name/gi/gitbutler/package.nix
@@ -10,14 +10,17 @@
   fetchFromGitHub,
   git,
   glib-networking,
+  openssh,
   jq,
   libgit2,
   makeBinaryWrapper,
   moreutils,
   nix-update-script,
-  nodejs,
+  nodejs_24,
+  nodejs-slim_24,
   oniguruma,
   openssl,
+  patchelf,
   pkg-config,
   fetchPnpmDeps,
   pnpmConfigHook,
@@ -31,17 +34,22 @@
   dart-sass,
 }:
 let
-  pnpm = pnpm_10;
+  # apps/web declares `engines.node = "24.x"`, but the default `nodejs` in
+  # nixpkgs is 26.x, and `pnpm install` then fails with
+  # ERR_PNPM_UNSUPPORTED_ENGINE. Pin the Node used at build time to 24:
+  # `pnpm.nodejs-slim` determines the Node version that runs pnpm inside
+  # `fetchPnpmDeps`, while `nodejs_24` is used for the frontend build itself.
+  pnpm = pnpm_10.override { nodejs-slim = nodejs-slim_24; };
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gitbutler";
-  version = "0.22.3";
+  version = "0.23.8";
 
   src = fetchFromGitHub {
     owner = "gitbutlerapp";
     repo = "gitbutler";
     tag = "release/${finalAttrs.version}";
-    hash = "sha256-nW3yCbpbIhawLQVV+DptzGYiFBSKcyAP89NtDWHJM+0=";
+    hash = "sha256-PeoI6FGNqvFTC5b3pklzNG9gvl+hp9lYPfVeeIXrD5U=";
   };
 
   # Let Tauri know what version we're building and deactivate the built-in updater
@@ -68,13 +76,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     patchShebangs "''${fixtureScripts[@]}"
   '';
 
-  cargoHash = "sha256-XRc2yok9K7f/vRAqgO78JUq/U36XSiUeOINupfOOSjw=";
+  cargoHash = "sha256-OcehwfEaYKnFPvSW/WN4BCBsWjdeYw79BG1rEaKEeqI=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-aqz9IbpvG0zOz7cQWpRzEtqLAgI250dN2bBTp1wBhkE=";
+    hash = "sha256-MMZDDjcT8D04jxXhQ7HsI7sQor7vhp4FuJBZ6MRBAs0=";
   };
 
   nativeBuildInputs = [
@@ -84,7 +92,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     desktop-file-utils
     jq
     moreutils
-    nodejs
+    nodejs_24
+    patchelf
     pkg-config
     pnpmConfigHook
     pnpm
@@ -112,25 +121,24 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "crates/gitbutler-tauri/tauri.conf.release.json"
   ];
 
-  nativeCheckInputs = [ git ];
+  nativeCheckInputs = [
+    git
+    openssh
+  ];
 
   cargoTestFlags = [
     "--workspace"
   ]
   # Exclude these workspace crates from testing
   ++ lib.concatMap (crate: [ "--exclude=${crate}" ]) [
-    # Requires Git directories
-    "but-core"
-    "but-rebase"
-    "but-workspace"
-    # Fails due to the issues above and below
-    "but-hunk-dependency"
-    # `Expecting driver to be located at "../../target/debug/gitbutler-cli" - we also assume a certain crate location`
-    # We're not (usually) building in debug mode and always have a different target directory, so...
-    "gitbutler-branch-actions"
-    "gitbutler-edit-mode"
-    "gitbutler-operating-modes"
-    "gitbutler-project"
+    # The experimental GPUI frontend: `but-gpui` hard-enables `but-tty`'s
+    # `terminal` feature, whose `libghostty-vt` vendored build runs Zig and
+    # downloads a Ghostty source tarball at build time, which cannot work in
+    # the sandbox. `but-gpui` is an optional dependency of `gitbutler-tauri`,
+    # so the build itself never needs it.
+    "but-gpui"
+    "but-ui-gpui"
+    "but-tty"
   ]
   ++ [
     "--"
@@ -183,6 +191,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   preBuild = ''
+    # Upstream declares a `devEngines.runtime` of Node 24.24.0, so pnpm
+    # installs the official nodejs.org binary as a `node@runtime` package and
+    # wires `node_modules/.bin/node` to it. That binary expects /lib64's
+    # dynamic loader and has no rpath, which doesn't work in the build
+    # sandbox. Patch it to use stdenv's interpreter and library paths.
+    runtimeNode=$(echo node_modules/.pnpm/node@runtime+*/node_modules/node/bin/node)
+    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "$runtimeNode"
+    patchelf --set-rpath "${stdenv.cc.cc.lib}/lib:$(cat $NIX_CC/nix-support/orig-libc)/lib" "$runtimeNode"
+
     # force the sass npm dependency to use our own sass binary instead of the bundled one
     substituteInPlace node_modules/.pnpm/sass-embedded@*/node_modules/sass-embedded/dist/lib/src/compiler-path.js \
       --replace-fail 'compilerCommand = (() => {' 'compilerCommand = (() => { return ["${lib.getExe dart-sass}"];'
