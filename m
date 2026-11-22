From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] nanoda-lib: 0.3.2 -> 0.4.32 [WIP]
Date: Sun, 22 Nov 2026 17:56:17 +0000
Message-ID: <591796.patch.be1a87619d99@nixpkgs.nixlore.dev>
In-Reply-To: <591796@nixpkgs.nixlore.dev>
References: <591796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591796/commits/be1a87619d9982bce8079aa48fecd7df0b699ef0
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nanoda-lib/package.nix | 22 ++++------------------
 1 file changed, 4 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/na/nanoda-lib/package.nix b/pkgs/by-name/na/nanoda-lib/package.nix
index 8f20e95711c8..88f798c035ba 100644
--- a/pkgs/by-name/na/nanoda-lib/package.nix
+++ b/pkgs/by-name/na/nanoda-lib/package.nix
@@ -2,39 +2,25 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
-  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nanoda-lib";
-  version = "0.3.2";
+  version = "0.4.32";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "ammkrn";
     repo = "nanoda_lib";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-YKoexQz/2Z+sxdNtJfNvkZRbLFff1SXaWRzTcrU9Oz4=";
+    rev = "0da9f98feadd3a0a2ef4b3dbcf52a298a6fef929";
+    hash = "sha256-Gr7KkmIwOJHBsQ9s+fU5lnZAOeDHxnyxsOGYKjuwHDs=";
   };
 
-  cargoHash = "sha256-Low43L/Yd/OLjfE+9om1gztfrdFhZptjJJEZg92m3xg=";
-
-  checkFlags = [
-    # Error: "failed to open configuration file: Os { code: 2, kind: NotFound, message: \"No such file or directory\" }"
-    "--skip=tests::declar::aesop_goal_unsafe"
-    "--skip=tests::declar::mutual_def"
-    "--skip=tests::natlit::e_nat_tests"
-    "--skip=tests::pretty_printer::pp_prelude"
-    "--skip=tests::stringlit::string_lit_tests"
-    "--skip=tests::util::check_prelude"
-  ];
-
-  passthru.updateScript = nix-update-script { };
+  cargoHash = "sha256-op1SXq5u99nUPwX6PLoE8ovvLeTrvY4AgtGH70lsMI0=";
 
   meta = {
     description = "Library implementing type inference/checking functionality based on the Lean theorem prover";
     homepage = "https://github.com/ammkrn/nanoda_lib";
-    changelog = "https://github.com/ammkrn/nanoda_lib/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ drupol ];
     mainProgram = "nanoda_bin";
