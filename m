From: "Levizor" <levizor@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lsd: fix completion installation
Date: Sat, 26 Dec 2026 18:30:27 +0000
Message-ID: <607727.patch.e5b5a337c7a9@nixpkgs.nixlore.dev>
In-Reply-To: <607727@nixpkgs.nixlore.dev>
References: <607727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607727/commits/e5b5a337c7a95fce096d75fcecdc7708d4ba696e
X-GitHub-Login: Levizor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lsd/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ls/lsd/package.nix b/pkgs/by-name/ls/lsd/package.nix
index 1a7a72cdf9ec..bec784f77c41 100644
--- a/pkgs/by-name/ls/lsd/package.nix
+++ b/pkgs/by-name/ls/lsd/package.nix
@@ -27,14 +27,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pandoc
   ];
 
+  env.SHELL_COMPLETIONS_DIR = "completions";
+
   postInstall = ''
     pandoc --standalone --to man doc/lsd.md -o lsd.1
     installManPage lsd.1
 
     installShellCompletion --cmd lsd \
-      --bash $releaseDir/build/lsd-*/out/lsd.bash \
-      --fish $releaseDir/build/lsd-*/out/lsd.fish \
-      --zsh $releaseDir/build/lsd-*/out/_lsd
+      --bash $SHELL_COMPLETIONS_DIR/lsd.bash \
+      --fish $SHELL_COMPLETIONS_DIR/lsd.fish \
+      --zsh $SHELL_COMPLETIONS_DIR/_lsd
   '';
 
   nativeCheckInputs = [ git ];
