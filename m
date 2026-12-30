From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/26] cargo: fix missing man pages
Date: Wed, 30 Dec 2026 12:30:15 +0000
Message-ID: <609411.patch.9136f9b1b0bd@nixpkgs.nixlore.dev>
In-Reply-To: <609411@nixpkgs.nixlore.dev>
References: <609411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609411/commits/9136f9b1b0bdc8051dee7fe7f233f3faa8bec293
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/development/compilers/rust/cargo.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/rust/cargo.nix b/pkgs/development/compilers/rust/cargo.nix
index 0fcdb265ea1c..bd42537ae024 100644
--- a/pkgs/development/compilers/rust/cargo.nix
+++ b/pkgs/development/compilers/rust/cargo.nix
@@ -72,7 +72,7 @@ rustPlatform.buildRustPackage.override
     postInstall = ''
       wrapProgram "$out/bin/cargo" --suffix PATH : "${rustc}/bin"
 
-      installManPage src/tools/cargo/src/etc/man/*
+      installManPage src/tools/cargo/etc/man/*
 
     ''
     + (
@@ -86,9 +86,9 @@ rustPlatform.buildRustPackage.override
       else
         ''
           installShellCompletion --cmd cargo \
-            --bash src/tools/cargo/src/etc/cargo.bashcomp.sh \
+            --bash src/tools/cargo/etc/cargo.bashcomp.sh \
             --fish ${pkgsBuildBuild.cargo}/share/fish/vendor_completions.d/*.fish \
-            --zsh src/tools/cargo/src/etc/_cargo
+            --zsh src/tools/cargo/etc/_cargo
         ''
     );
 
