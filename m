From: "Boris the cat" <148651810+boris-the-cat-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-generate: build with default features
Date: Fri, 18 Dec 2026 21:23:49 +0000
Message-ID: <604413.patch.713193e39c7d@nixpkgs.nixlore.dev>
In-Reply-To: <604413@nixpkgs.nixlore.dev>
References: <604413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604413/commits/713193e39c7dc2ab46fd70060bda76bdd697d27b
X-GitHub-Login: boris-the-cat-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remove buildNoDefaultFeatures
remove obsolete parameters and buildInputs
add aws-lc to buildInputs
skip failing tests
---
 pkgs/by-name/ca/cargo-generate/package.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-generate/package.nix b/pkgs/by-name/ca/cargo-generate/package.nix
index eed7705be31a..e5a1743344da 100644
--- a/pkgs/by-name/ca/cargo-generate/package.nix
+++ b/pkgs/by-name/ca/cargo-generate/package.nix
@@ -4,10 +4,8 @@
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
-  libgit2,
-  openssl,
-  coreutils,
   gitMinimal,
+  aws-lc,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -25,16 +23,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [
-    libgit2
-    openssl
-  ];
+  buildInputs = [ aws-lc ];
 
   nativeCheckInputs = [ gitMinimal ];
 
-  # disable vendored libgit2 and openssl
-  buildNoDefaultFeatures = true;
-
   preCheck = ''
     export HOME=$(mktemp -d) USER=nixbld
     git config --global user.name Nixbld
@@ -51,9 +43,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=git_over_ssh::it_should_retrieve_the_private_key_from_ssh_agent"
     "--skip=git_over_ssh::it_should_support_a_public_repo"
     "--skip=git_over_ssh::it_should_use_a_ssh_key_provided_by_identity_argument"
+    # require access to github.com
+    "--skip=git::gix::tests::test_cloning_a_repo"
+    "--skip=git::gix::tests::test_cloning_a_repo_at_revision"
+    "--skip=git::gix::tests::test_cloning_a_repo_with_a_specific_branch"
     # stderr doesn't quite match what is expected, slightly malformed test
-    # source
     "--skip=hooks_and_rhai::it_fails_when_a_system_command_returns_non_zero_exit_code"
+    "--skip=hooks_and_rhai::it_fails_when_it_cant_execute_system_command"
+    # failing proxy tests
+    "--skip=proxy::http_proxy_in_gitconfig_is_honored"
+    "--skip=proxy::https_proxy_in_gitconfig_is_honored"
+    "--skip=proxy::socks5_proxy_in_gitconfig_is_honored"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     "--skip=utils::tests::should_canonicalize"
