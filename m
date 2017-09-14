From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] clang multi: Fix post bintools wrapper
Date: Thu, 14 Sep 2017 20:59:37 +0000
Message-ID: <29396.patch.84fb59e0be30@nixpkgs.nixlore.dev>
In-Reply-To: <29396@nixpkgs.nixlore.dev>
References: <29396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29396/commits/84fb59e0be30504e16ed428c34f1b321f6187fbe
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/multi.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/llvm/multi.nix b/pkgs/development/compilers/llvm/multi.nix
index 0fa0eb3404d8..b4f2f8f9d6f6 100644
--- a/pkgs/development/compilers/llvm/multi.nix
+++ b/pkgs/development/compilers/llvm/multi.nix
@@ -36,6 +36,10 @@ let
     # Most of the magic is done by setting the --gcc-toolchain option below
     libc = gcc_multi_sysroot;
 
+    bintools = clang.bintools.override {
+      libc = gcc_multi_sysroot;
+    };
+
     extraBuildCommands = ''
       sed -e '$a --gcc-toolchain=${gcc_multi_sysroot}' -i $out/nix-support/libc-cflags
     '';
