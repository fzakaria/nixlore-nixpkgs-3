From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] nanoda-lib: 0.3.2 -> 0.4.33 [WIP]
Date: Sun, 22 Nov 2026 17:56:19 +0000
Message-ID: <591796.patch.88796af012e5@nixpkgs.nixlore.dev>
In-Reply-To: <591796@nixpkgs.nixlore.dev>
References: <591796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591796/commits/88796af012e5d494aad0937b7fd90e2264d55c41
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nanoda-lib/package.nix | 22 ++++------------------
 1 file changed, 4 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/na/nanoda-lib/package.nix b/pkgs/by-name/na/nanoda-lib/package.nix
index 8f20e95711c8..4af667d147b8 100644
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
+  version = "0.4.33";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "ammkrn";
     repo = "nanoda_lib";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-YKoexQz/2Z+sxdNtJfNvkZRbLFff1SXaWRzTcrU9Oz4=";
+    rev = "a815a6a0e75c191c840b2c6fec03c7ec5f46da91";
+    hash = "sha256-7h3Kvi8QdAZ5NLWjqGY7c0G30zUGERUV7IczyMYbQaU=";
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
+  cargoHash = "sha256-CMH2WOvzBCl3nNLiwlZoO5ISkhE0c7EXHYS+civFlo8=";
 
   meta = {
     description = "Library implementing type inference/checking functionality based on the Lean theorem prover";
     homepage = "https://github.com/ammkrn/nanoda_lib";
-    changelog = "https://github.com/ammkrn/nanoda_lib/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ drupol ];
     mainProgram = "nanoda_bin";
