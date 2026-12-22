From: "wrench-exile-legacy" <hello@wrenchd.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mailspring: 1.26.2 -> 2.0.2
Date: Tue, 22 Dec 2026 13:59:56 +0000
Message-ID: <605989.patch.cd2cc5de7df1@nixpkgs.nixlore.dev>
In-Reply-To: <605989@nixpkgs.nixlore.dev>
References: <605989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605989/commits/cd2cc5de7df102367ffe0fb88cb7ebe9d8c60168
X-GitHub-Login: wrench-exile-legacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Foundry376/Mailspring/releases/tag/2.0.2

Updates mailspring to electron 45.

New version patches better-sqlite3 in postinstall.js, so
better-sqlite3-csp-eval.patch introduced to cover that functionality,
as postinstall.js is generally a minefield of impure dependencies..

The better-sqlite3 dependency is compiled from source as the newer
version ships  prebuilt binaries that can't find libstdc++.
---
 doc/release-notes/rl-2705.section.md          |  3 +++
 .../mailspring/better-sqlite3-csp-eval.patch  | 11 ++++++++
 pkgs/by-name/ma/mailspring/package.nix        | 26 ++++++++++++++-----
 3 files changed, 34 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/ma/mailspring/better-sqlite3-csp-eval.patch

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 9638d0ec3e0a..2a9568216abc 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -83,6 +83,9 @@
   The GNOME Shell extension requires GNOME Shell 51.
   On first start, the daemon offers to migrate the existing history to one of the new storage backends (text or SQLite, optionally encrypted); declining the dialog keeps the current format.
 
+- `mailspring` has been updated from 1.26.2 to [2.0.2](https://github.com/Foundry376/Mailspring/releases/tag/2.0.2), which now requires macOS 13 or later.
+  On Linux, the sync engine now checks TLS certificate hostnames and prompts before trusting self-signed certificates.
+
 ## Other Notable Changes {#sec-nixpkgs-release-27.05-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/pkgs/by-name/ma/mailspring/better-sqlite3-csp-eval.patch b/pkgs/by-name/ma/mailspring/better-sqlite3-csp-eval.patch
new file mode 100644
index 000000000000..01244414e1b8
--- /dev/null
+++ b/pkgs/by-name/ma/mailspring/better-sqlite3-csp-eval.patch
@@ -0,0 +1,11 @@
+--- a/app/node_modules/better-sqlite3/lib/database.js
++++ b/app/node_modules/better-sqlite3/lib/database.js
+@@ -106,7 +106,7 @@
+ 	if (!keys.includes('__proto__')) {
+ 		const parameters = keys.map((_, index) => `v${index}`).join(',');
+ 		const properties = keys.map((key, index) => `${JSON.stringify(key)}:v${index}`).join(',');
+-		return Function(`return (${parameters}) => ({${properties}})`)();
++		try { return Function(`return (${parameters}) => ({${properties}})`)(); } catch (err) { if (!(err instanceof EvalError)) throw err; }
+ 	}
+ 	return (...values) => {
+ 		const row = {};
diff --git a/pkgs/by-name/ma/mailspring/package.nix b/pkgs/by-name/ma/mailspring/package.nix
index a017cb6ca462..8ba789a33586 100644
--- a/pkgs/by-name/ma/mailspring/package.nix
+++ b/pkgs/by-name/ma/mailspring/package.nix
@@ -8,24 +8,25 @@
 
   actool,
   makeBinaryWrapper,
+  node-gyp,
   pkg-config,
   wrapGAppsHook3,
   zip,
 
-  electron_44,
+  electron_45,
   html-tidy,
 
   # Command line arguments which are always set e.g "--password-store=kwallet6"
   commandLineArgs ? "",
 }:
 let
-  version = "1.26.2";
+  version = "2.0.2";
 
   src = fetchFromGitHub {
     owner = "Foundry376";
     repo = "Mailspring";
     tag = version;
-    hash = "sha256-juSvarPaDtFU8CElFzFvgqck64CB1l/W+IC41bU3AtY=";
+    hash = "sha256-/bl8JZoC9n0pcaM7JrYgZgg3W5c33gOk8Ju50F9RO7c=";
     fetchSubmodules = true;
   };
 
@@ -33,7 +34,7 @@ let
     ./remove-rpm-deb-and-macos-package-generation.patch
   ];
 
-  electron = electron_44;
+  electron = electron_45;
 
   mailspring-sync = callPackage ./mailsync.nix { inherit src version; };
 
@@ -41,7 +42,7 @@ let
     pname = "mailspring-app";
     inherit version src patches;
     postPatch = "cd app"; # we don't use sourceRoot so that we don't have to make the patch relative to it
-    npmDepsHash = "sha256-HxV91J+m5i47OhaqLbvQ/5YAGTCLcLIxTR4Zv0hyAks=";
+    npmDepsHash = "sha256-CJw/O+LHB6cZ8nw4iiJ1DvhRtaWJzZAZLcKKQUKtqo4=";
     dontNpmBuild = true;
     env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
@@ -67,10 +68,11 @@ buildNpmPackage (finalAttrs: {
   pname = "mailspring";
   inherit version src patches;
 
-  npmDepsHash = "sha256-XRyhz1hdiohotxHDDXtmLmUgGpdKqE8JQ1drZRKrtrQ=";
+  npmDepsHash = "sha256-KOWntZJqv2cLrCN8l6y1+DpfaqbL54BVIV52bsWK3KM=";
 
   nativeBuildInputs = [
     makeBinaryWrapper
+    node-gyp
     pkg-config
     wrapGAppsHook3
     zip
@@ -95,6 +97,9 @@ buildNpmPackage (finalAttrs: {
 
     cp ${mailspring-sync}/bin/mailsync app/mailsync
 
+    # Since we removed scripts/postinstall.js, we need to patch better-sqlite3 like patchBetterSqliteRowFactory.
+    patch -p1 < ${./better-sqlite3-csp-eval.patch}
+
     # Remove nix sandbox violating steps from the build script
     substituteInPlace app/build/build.js \
       --replace-fail "runWriteCommitHashIntoPackage," "" \
@@ -123,6 +128,15 @@ buildNpmPackage (finalAttrs: {
     pushd app
     npm rebuild
     popd
+
+    # Since better-sqlite3 ships with gypfile set to false, npm rebuild skips it.
+    # We need to build it from source against the electron headers so it finds libstdc++.
+    pushd app/node_modules/better-sqlite3
+    node-gyp rebuild --release --force_build=1 \
+      --nodedir="${electron.headers}" \
+      --target="${electron.version}"
+    rm -rf prebuilds
+    popd
   '';
 
   installPhase = ''
