From: "phucisstupid" <125681538+phucisstupid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mise: 2026.11.6 -> 2026.12.8
Date: Wed, 09 Dec 2026 09:24:35 +0000
Message-ID: <599762.patch.d6daa2cfc47d@nixpkgs.nixlore.dev>
In-Reply-To: <599762@nixpkgs.nixlore.dev>
References: <599762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599762/commits/d6daa2cfc47d7416a0ae7f0ca7bd8d7cd14c1b27
X-GitHub-Login: phucisstupid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jdx/mise/blob/v2026.12.8/CHANGELOG.md
Assisted-by: Antigravity (Gemini 4 Hydrogen)
---
 pkgs/by-name/mi/mise/package.nix | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mi/mise/package.nix b/pkgs/by-name/mi/mise/package.nix
index 22e62f822a80..86723295847f 100644
--- a/pkgs/by-name/mi/mise/package.nix
+++ b/pkgs/by-name/mi/mise/package.nix
@@ -27,16 +27,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mise";
-  version = "2026.11.6";
+  version = "2026.12.8";
 
   src = fetchFromGitHub {
     owner = "jdx";
     repo = "mise";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3F3KGCq2HeNRJVGPG9juojmhrPObZM6l0r6lIa54hXg=";
+    hash = "sha256-JUxfSKIWambdF05eRYAeq7O4/wLacZZ+DOvtFB/TBJI=";
   };
 
-  cargoHash = "sha256-nN/TdmKrNtQIyVhRzKlYPBEh8yGB1+CZli2fjlO/OTo=";
+  cargoHash = "sha256-BIZzzkpORLCcTGJB43mhsWgB91QF6WzM6BPGoI1BwEA=";
 
   nativeBuildInputs = [
     cmake
@@ -165,6 +165,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # runs the completer with PATH=/usr/bin:/bin, which needs awk
     "--skip"
     "cli::completion::shell_name_tests::a_run_completer_does_not_evaluate_the_words_it_is_given"
+    # cargoSetupHook writes .cargo/config.toml in an ancestor of tempdir
+    "--skip"
+    "backend::cargo::native_binstall::tests::cargo_registry_config_sends_the_install_to_cargo"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # shell out to macOS system binaries that the darwin sandbox refuses to exec
@@ -204,6 +207,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # chmods setuid, which the sandbox refuses
     "--skip"
     "system_install::tests::archive_boundary"
+    # ownership checks want every path component up to / owned by root or the
+    # build user, which the Linux sandbox user namespace does not provide
+    "--skip"
+    "plugins::system_plugins::tests::"
+    "--skip"
+    "config::config_file::typed_consent::tests::ownership_checks_each_link_on_the_way"
+    "--skip"
+    "config::config_file::typed_consent::tests::ownership_checks_the_directories_a_link_leads_through"
+    # fails under nested sandboxing in Linux build sandboxes
+    "--skip"
+    "sandbox::landlock::tests::test_network_only_sandbox_keeps_reparenting_an_outer_sandbox_allows"
   ];
 
   # every test process resets the same fixed $HOME/cwd
@@ -258,7 +272,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
             for shl in bash fish zsh; do
               echo "testing $shl"
-              usage complete-word --shell $shl --file <(mise usage)
+              usage complete-word --shell $shl --file <(mise usage) -- mise ""
             done
 
             touch $out
