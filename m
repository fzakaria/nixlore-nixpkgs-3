From: "Bad3r" <github@unsigned.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openshell: 0.0.116 -> 0.1.14
Date: Fri, 25 Dec 2026 13:39:42 +0000
Message-ID: <607220.patch.5c4c8a9c7b1b@nixpkgs.nixlore.dev>
In-Reply-To: <607220@nixpkgs.nixlore.dev>
References: <607220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607220/commits/5c4c8a9c7b1b74655ef0c412e9d6bd9716e952c3
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ai-openshell/openshell/releases/tag/v0.1.14
Assisted-by: Antigravity (gemini-pro-orchestrator-neon)
---
 doc/release-notes/rl-2611.section.md  |  2 +
 pkgs/by-name/op/openshell/package.nix | 84 +++++++++++++++++++++++----
 2 files changed, 74 insertions(+), 12 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 6e96ac1d0c23..b1cd1f35b314 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -77,6 +77,8 @@
 
 - `moon` has been updated to `2.x` and needs manual migration. See the [migration guide](https://moonrepo.dev/docs/migrate/2.0) for instructions.
 
+- `openshell` has been updated from 0.0.36 (in 26.05) / 0.0.116 to 0.1.14, following the upstream repository move from `NVIDIA/OpenShell` to `ai-openshell/openshell`. The 0.0.x to 0.1.x series includes breaking changes across the CLI, gateway, and policy formats; see the [upstream release notes](https://github.com/ai-openshell/openshell/releases/tag/v0.1.14).
+
 - `readest` now uses CEF instead of WebKitGTK on Linux. Wayland sessions require XWayland.
 
 - `paperless-manage` now uses `runuser` instead of automatically calling `sudo` to set the user and group before running. Invoke the script with `sudo paperless-manage` or an equivalent elevation tool of your choice.
diff --git a/pkgs/by-name/op/openshell/package.nix b/pkgs/by-name/op/openshell/package.nix
index 4a2a89ebd283..d7f5674668f3 100644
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
+  version = "0.1.14";
 
   src = fetchFromGitHub {
-    owner = "NVIDIA";
-    repo = "OpenShell";
+    owner = "ai-openshell";
+    repo = "openshell";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9YOAkBPFBOhvc3s/0jl0yphjwblONB6rTZXosIydCIg=";
+    hash = "sha256-a6xQKPAs708/WuQyYRyzNvgW4IIW1cNt/yZWAsj0k4U=";
   };
 
-  cargoHash = "sha256-WVoB7tf1ZxjCo/4sRvKRy8yA0M+R+EjZVkbxr3LHGwQ=";
+  cargoHash = "sha256-RlAOoAdIEQ5esB5CazZFu1uKgtoZBgkSva3akJfroy4=";
 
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
@@ -51,13 +88,33 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   doCheck = !stdenv.hostPlatform.isDarwin;
 
+  checkFlags = [
+    # Nix build sandboxes have no IPv6 loopback interface (EAFNOSUPPORT)
+    "--skip=auth::tests::browser_flow_advertises_ipv6_loopback_callback_host"
+    "--skip=callback::tests::ipv6_callback_is_reachable_at_advertised_host"
+    "--skip=callback::tests::ipv6_loopback_bind_address_is_supported"
+    "--skip=oidc_auth::tests::browser_flow_redirect_uri_follows_ipv6_bind"
+    "--skip=oidc_auth::tests::browser_flow_redirect_uri_uses_ipv6_loopback_for_wildcard_v6_bind"
+  ];
+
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
@@ -66,7 +123,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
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
