From: "Hamish Mackenzie" <Hamish.K.Mackenzie@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust: fix disabling of fragile test
Date: Sun, 11 Feb 2018 23:11:29 +0000
Message-ID: <34862.patch.ca74ad35f421@nixpkgs.nixlore.dev>
In-Reply-To: <34862@nixpkgs.nixlore.dev>
References: <34862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34862/commits/ca74ad35f421357fe4e194c11ad6fa56ec275131
X-GitHub-Login: hamishmack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests in the run-make directory are all in subdirectories
---
 pkgs/development/compilers/rust/rustc.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index 9d6f641bc46c..efed388ce4ca 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -86,7 +86,7 @@ stdenv.mkDerivation {
 
     # Disable fragile tests.
     rm -vr src/test/run-make/linker-output-non-utf8 || true
-    rm -vr src/test/run-make/issue-26092.rs || true
+    rm -vr src/test/run-make/issue-26092 || true
 
     # Remove test targeted at LLVM 3.9 - https://github.com/rust-lang/rust/issues/36835
     rm -vr src/test/run-pass/issue-36023.rs || true
