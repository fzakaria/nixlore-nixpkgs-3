From: "Levizor" <levizor@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] lsd: fix completion installation
Date: Fri, 18 Dec 2026 23:02:52 +0000
Message-ID: <604439.patch.eb993abaa3db@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/eb993abaa3db3dbe1c8e4e885e73cc9ef4e777b3
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lsd/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ls/lsd/package.nix b/pkgs/by-name/ls/lsd/package.nix
index c7f7dfb9085c..0f177934ca21 100644
--- a/pkgs/by-name/ls/lsd/package.nix
+++ b/pkgs/by-name/ls/lsd/package.nix
@@ -34,14 +34,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libgit2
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
