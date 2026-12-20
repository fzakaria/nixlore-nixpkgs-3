From: "phuclee" <125681538+phucisstupid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mise: 2026.11.6 -> 2026.12.14
Date: Sun, 20 Dec 2026 18:13:10 +0000
Message-ID: <605148.patch.8ae5f34c2cc3@nixpkgs.nixlore.dev>
In-Reply-To: <605148@nixpkgs.nixlore.dev>
References: <605148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605148/commits/8ae5f34c2cc342fc9b406f5142961f8deab4caae
X-GitHub-Login: phucisstupid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220181310.793ciPjXXHatp2annNQXYLf9uoG9v_-Cv_z-WDoni-c@z>

Assisted-by: OpenAI Codex (GPT-6.3 Astra)
---
 pkgs/by-name/mi/mise/package.nix | 32 +++++++++++++++++++++++++-------
 1 file changed, 25 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/mi/mise/package.nix b/pkgs/by-name/mi/mise/package.nix
index 8b8c8cc2a975..a3bb30689422 100644
--- a/pkgs/by-name/mi/mise/package.nix
+++ b/pkgs/by-name/mi/mise/package.nix
@@ -27,16 +27,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mise";
-  version = "2026.11.6";
+  version = "2026.12.14";
 
   src = fetchFromGitHub {
     owner = "jdx";
     repo = "mise";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3F3KGCq2HeNRJVGPG9juojmhrPObZM6l0r6lIa54hXg=";
+    hash = "sha256-zBmhRDnpW9X7lkArPlDBb3zQTD6j+UNNiajjQoatVpU=";
   };
 
-  cargoHash = "sha256-nN/TdmKrNtQIyVhRzKlYPBEh8yGB1+CZli2fjlO/OTo=";
+  cargoHash = "sha256-cDW2pkkfT/jGCIxgpEv+yxN3Jw5uNi+rZuAkxKRW1Ts=";
 
   # https://github.com/jdx/mise/issues/16409
   buildNoDefaultFeatures = stdenv.hostPlatform.isDarwin;
@@ -100,6 +100,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
         'fs::create_dir_all(contents.join("_CodeSignature"))?; fs::write(contents.join("_CodeSignature/CodeResources"), b"")?; let signed = codesign.arg(&output).output()?;'
   '';
 
+  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace ./crates/mise-util/src/cmd.rs \
+      --replace-fail '"/bin/ps"' '"${darwin.ps}/bin/ps"'
+  '';
+
   nativeCheckInputs = [
     cacert
     coreutils
@@ -212,6 +217,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # chmods setuid, which the sandbox refuses
     "--skip"
     "system_install::tests::archive_boundary"
+    # https://github.com/NixOS/nixpkgs/pull/597104
+    # The sandbox's user namespace does not preserve ownership of parent directories.
+    "--skip"
+    "plugins::system_plugins::tests::"
+    "--skip"
+    "config::config_file::typed_consent::tests::ownership_checks_each_link_on_the_way"
+    "--skip"
+    "config::config_file::typed_consent::tests::ownership_checks_the_directories_a_link_leads_through"
+    # Requires nested Landlock sandboxes.
+    "--skip"
+    "sandbox::landlock::tests::test_network_only_sandbox_keeps_reparenting_an_outer_sandbox_allows"
   ];
 
   # every test process resets the same fixed $HOME/cwd
@@ -221,9 +237,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # much of the suite moved into the mise-util workspace crate
     "--package=mise"
     "--package=mise-util"
-  ]
-  ++ lib.optional (!stdenv.hostPlatform.isDarwin) "--all-features"
-  ++ [ "--no-fail-fast" ];
+    # reaches_a_server_that_requires_tls_1_3 also needs the native-tls feature.
+    "--package=mise-tls"
+    "--all-features"
+    "--no-fail-fast"
+  ];
 
   # HTTP tests use mock servers that bind to localhost. Without this, darwin builds fail.
   __darwinAllowLocalNetworking = true;
@@ -266,7 +284,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
             for shl in bash fish zsh; do
               echo "testing $shl"
-              usage complete-word --shell $shl --file <(mise usage)
+              usage complete-word --shell $shl --file <(mise usage) -- mise ""
             done
 
             touch $out
