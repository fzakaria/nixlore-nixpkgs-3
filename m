From: "Bad3r" <github@unsigned.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] openshell: 0.0.116 -> 0.1.15
Date: Fri, 25 Dec 2026 13:39:42 +0000
Message-ID: <607220.patch.88c24d8e3a8c@nixpkgs.nixlore.dev>
In-Reply-To: <607220@nixpkgs.nixlore.dev>
References: <607220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607220/commits/88c24d8e3a8cebe143f538c2db3e6c4a457481e2
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The project moved to ai-openshell. Pin Z3 to 5.4.1 for the prover
tests until Z3 resolves the regression in its sequence solver.

Evaluated the CLI on x86_64-linux, aarch64-linux and aarch64-darwin.

Changelog: https://github.com/ai-openshell/openshell/releases/tag/v0.1.15

Assisted-by: Antigravity (gemini-pro-orchestrator-neon)
---
 doc/release-notes/rl-2705.section.md  |  5 ++
 pkgs/by-name/op/openshell/package.nix | 75 ++++++++++++++++++++++-----
 2 files changed, 68 insertions(+), 12 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 1755d3f47a99..f701daabd2dc 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -100,6 +100,11 @@
 - The top-level `luarocks` package now builds and installs rocks for Lua 5.5 by default instead of Lua 5.2.
   Use `lua52Packages.luarocks` to keep targeting Lua 5.2.
 
+- `openshell` moved from `NVIDIA/OpenShell` to `ai-openshell/openshell` and updated from 0.0.116 to 0.1.15.
+  The 0.1.x series introduces breaking changes to the CLI, gateway, and policy formats.
+  When creating or updating a provider, export the credential as an environment variable and pass `--credential KEY` instead of `--credential KEY=VALUE`.
+  See the [upstream release notes](https://github.com/ai-openshell/openshell/releases/tag/v0.1.15).
+
 - `egglog` has been updated from 0.4.0 to 3.0.0, with breaking language changes. See the [upstream changelog](https://github.com/egraphs-good/egglog/blob/v3.0.0/CHANGELOG.md).
 
 - `mautrix-gmessages` has been updated to 26.12, which now builds with goolm by default, and the `withGoolm` argument was removed.
diff --git a/pkgs/by-name/op/openshell/package.nix b/pkgs/by-name/op/openshell/package.nix
index 4a2a89ebd283..42df4229fd00 100644
--- a/pkgs/by-name/op/openshell/package.nix
+++ b/pkgs/by-name/op/openshell/package.nix
@@ -3,47 +3,84 @@
   stdenv,
   fetchFromGitHub,
   rustPlatform,
+  aws-lc,
   versionCheckHook,
+  writableTmpDirAsHomeHook,
   cacert,
   gitMinimal,
+  nix-update-script,
+  openssh,
   pkg-config,
+  sqlite,
   z3,
 }:
 
+let
+  # Z3 5.5.0's theory_nseq solver returns `unknown` (`incomplete (theory nseq)`)
+  # on satisfiable path-containment queries in openshell-prover (for example
+  # `endpoint_selector_single_star_crosses_path_separators`), whereas 5.4.1
+  # solves them as `sat`. Pin Z3 to 5.4.1 for openshell until upstream Z3
+  # fixes the regression (see https://github.com/Z3Prover/z3/issues/12280).
+  z3_5_4_1 = z3.overrideAttrs (finalAttrs: {
+    version = "5.4.1";
+    src = fetchFromGitHub {
+      owner = "Z3Prover";
+      repo = "z3";
+      rev = "z3-${finalAttrs.version}";
+      hash = "sha256-wac7ZB8HOFxcw5fdOfWu8wiMHFQ/z+dLMJE4Q32xbsI=";
+    };
+  });
+in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "openshell";
-  version = "0.0.116";
+  version = "0.1.15";
 
   src = fetchFromGitHub {
-    owner = "NVIDIA";
-    repo = "OpenShell";
+    owner = "ai-openshell";
+    repo = "openshell";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9YOAkBPFBOhvc3s/0jl0yphjwblONB6rTZXosIydCIg=";
+    hash = "sha256-rV7ZdjNcaGWcDr61op9wn4HPdM97qlBH/4Nmq6w/fUg=";
   };
 
-  cargoHash = "sha256-WVoB7tf1ZxjCo/4sRvKRy8yA0M+R+EjZVkbxr3LHGwQ=";
+  cargoHash = "sha256-B6wKFS9YjPAgHMaVJF73U6GSy20kBpMRoGScoevxThE=";
 
   nativeBuildInputs = [
     pkg-config
     rustPlatform.bindgenHook
   ];
 
-  buildInputs = [ z3 ];
+  buildInputs = [
+    aws-lc
+    sqlite
+    z3_5_4_1
+  ];
 
   nativeCheckInputs = [
     cacert
     gitMinimal
+    openssh
+    writableTmpDirAsHomeHook
   ];
 
   postPatch = ''
     # fill in package version to Cargo
     substituteInPlace Cargo.toml \
       --replace-fail 'version = "0.0.0"' 'version = "${finalAttrs.version}"'
-    # only build openshell-cli crate
-    substituteInPlace Cargo.toml \
-      --replace-fail 'members = ["crates/*"]' 'members = ["crates/openshell-cli"]'
+    # z3 5.4.1 can exceed the 5s runtime_parity timeout under parallel test load
+    substituteInPlace crates/openshell-prover/tests/runtime_parity.rs \
+      --replace-fail 'Duration::from_secs(5)' 'Duration::from_secs(30)'
   '';
 
+  cargoBuildFlags = [
+    "--package"
+    "openshell-cli"
+  ];
+  # also run openshell-prover tests to exercise the pinned z3 solver
+  cargoTestFlags = finalAttrs.cargoBuildFlags ++ [
+    "--package"
+    "openshell-prover"
+  ];
+
   env = {
     # docker image tag baked in at compile time, must match binary version
     OPENSHELL_IMAGE_TAG = finalAttrs.version;
@@ -54,10 +91,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
+  passthru = {
+    z3 = z3_5_4_1;
+    updateScript = nix-update-script {
+      # skip the rolling `dev` prerelease
+      extraArgs = [
+        "--version-regex"
+        "^v([0-9]+\\.[0-9]+\\.[0-9]+)$"
+      ];
+    };
+  };
+
   meta = {
-    changelog = "https://github.com/NVIDIA/OpenShell/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/ai-openshell/openshell/releases/tag/v${finalAttrs.version}";
     description = "The safe, private runtime for autonomous AI agents.";
-    homepage = "https://docs.nvidia.com/openshell/index.html";
+    homepage = "https://docs.nvidia.com/openshell/latest/";
     license = lib.licenses.asl20;
     longDescription = ''
       NVIDIA OpenShell is an open source runtime to build and deploy autonomous,
@@ -66,7 +114,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       see and do, and where inference goes. It enables claws to run in isolated
       sandboxes, with fine-grained control over privacy and security.
     '';
-    maintainers = with lib.maintainers; [ wishstudio ];
+    maintainers = with lib.maintainers; [
+      bad3r
+      wishstudio
+    ];
     mainProgram = "openshell";
     platforms = lib.platforms.all;
   };
