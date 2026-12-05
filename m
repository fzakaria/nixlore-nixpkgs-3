From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/28] sequoia-sqv: fix missing man page and shell completions
Date: Sat, 05 Dec 2026 22:12:34 +0000
Message-ID: <598119.patch.304862abfe8c@nixpkgs.nixlore.dev>
In-Reply-To: <598119@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119/commits/304862abfe8cc2628738fde0e8432a2ac7b69b32
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/se/sequoia-sqv/package.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/se/sequoia-sqv/package.nix b/pkgs/by-name/se/sequoia-sqv/package.nix
index e271671df08e..962ccbbc1811 100644
--- a/pkgs/by-name/se/sequoia-sqv/package.nix
+++ b/pkgs/by-name/se/sequoia-sqv/package.nix
@@ -30,18 +30,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     nettle_3
   ];
-  # Install shell completion files and manual pages. Unfortunately it is hard to
-  # predict the paths to all of these files generated during the build, and it
-  # is impossible to control these using `$OUT_DIR` or alike, as implied by
-  # upstream's `build.rs`. This is a general Rust issue also discussed in
-  # https://github.com/rust-lang/cargo/issues/9661, also discussed upstream at:
-  # https://gitlab.com/sequoia-pgp/sequoia-wot/-/issues/56
+
+  env.ASSET_OUT_DIR = "target";
+
   postInstall = ''
-    installManPage target/*/release/build/*/out/man-pages/sqv.1
+    installManPage ${finalAttrs.env.ASSET_OUT_DIR}/man-pages/sqv.1
     installShellCompletion --cmd sqv \
-      --zsh target/*/release/build/*/out/shell-completions/_sqv \
-      --bash target/*/release/build/*/out/shell-completions/sqv.bash \
-      --fish target/*/release/build/*/out/shell-completions/sqv.fish
+      --zsh ${finalAttrs.env.ASSET_OUT_DIR}/shell-completions/_sqv \
+      --bash ${finalAttrs.env.ASSET_OUT_DIR}/shell-completions/sqv.bash \
+      --fish ${finalAttrs.env.ASSET_OUT_DIR}/shell-completions/sqv.fish
   '';
 
   doCheck = true;
