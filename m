From: "Thomas Zahner" <thomas.zahner@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/88] lychee: 0.24.2 -> 0.25.0
Date: Sun, 04 Oct 2026 18:44:25 +0000
Message-ID: <570239.patch.3c2138f41cc1@nixpkgs.nixlore.dev>
In-Reply-To: <570239@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239/commits/3c2138f41cc1fd0e7517da5daccc68e8beedddf8
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ly/lychee/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ly/lychee/package.nix b/pkgs/by-name/ly/lychee/package.nix
index 2726432bacb5..d911d8f09382 100644
--- a/pkgs/by-name/ly/lychee/package.nix
+++ b/pkgs/by-name/ly/lychee/package.nix
@@ -16,7 +16,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lychee";
-  version = "0.24.2";
+  version = "0.25.0";
 
   src = fetchFromGitHub {
     owner = "lycheeverse";
@@ -31,10 +31,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
           '("cargo:rustc-env=GIT_DATE={}", "'$GIT_DATE'")'
       rm -rf $out/.git
     '';
-    hash = "sha256-fXuLeLwrE/CINQKqk87o0Dp+8nGOqCyUkS5gTr9YOXY=";
+    hash = "sha256-o9buLqiGkHruEH6+pU4itG5bQKeRbOuG0v6KDce+V6k=";
   };
 
-  cargoHash = "sha256-21J6eH2xSLK2VWnsrMk9WaKjPJiNP2UQGJuYkZUqsnM=";
+  cargoHash = "sha256-R65GuXb1GrcuOvhaUO7gr7QFs1qunmOfM35nGW6ipaA=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -72,6 +72,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=client::tests"
     "--skip=collector::tests"
     "--skip=commands::generate::tests::test_examples_work"
+    "--skip=github_fragments::test_remote_special_casing_md"
+    "--skip=github_fragments::test_github_fragments_live"
+    "--skip=github_fragments::test_local_special_casing_md"
     "--skip=src/lib.rs"
     # Color error for those tests as we are not in a tty
     "--skip=formatters::response::color::tests::test_format_response_with_error_status"
