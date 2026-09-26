From: "LCS-Dev" <xtremexspc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_23.lldb: fix build on darwin
Date: Sat, 26 Sep 2026 00:15:38 +0000
Message-ID: <567008.patch.fd7886b1d834@nixpkgs.nixlore.dev>
In-Reply-To: <567008@nixpkgs.nixlore.dev>
References: <567008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567008/commits/fd7886b1d8340fd5bc33534cc603cd37d674afab
X-GitHub-Login: LCS-Dev-Ergos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LLDB 23 always ad-hoc signs the lldb driver on Apple platforms, even without a codesigning identity, and does so through `xcrun codesign`, which is not available in the sandbox. Provide sigtool's codesign and point CMake at it directly.

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
---
 pkgs/development/compilers/llvm/common/lldb/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/lldb/default.nix b/pkgs/development/compilers/llvm/common/lldb/default.nix
index ec43ac177fce..c6e16ede2527 100644
--- a/pkgs/development/compilers/llvm/common/lldb/default.nix
+++ b/pkgs/development/compilers/llvm/common/lldb/default.nix
@@ -94,6 +94,9 @@ stdenv.mkDerivation (
       makeWrapper
       lua5_3
     ]
+    ++ lib.optionals (stdenv.hostPlatform.isDarwin && lib.versionAtLeast release_version "23") [
+      darwin.sigtool
+    ]
     ++ lib.optionals enableManpages [
       python3.pkgs.sphinx
       python3.pkgs.myst-parser
@@ -130,6 +133,9 @@ stdenv.mkDerivation (
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       (lib.cmakeBool "LLDB_USE_SYSTEM_DEBUGSERVER" true)
     ]
+    ++ lib.optionals (stdenv.hostPlatform.isDarwin && lib.versionAtLeast release_version "23") [
+      (lib.cmakeFeature "CMAKE_CODESIGN" (lib.getExe' darwin.sigtool "codesign"))
+    ]
     ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
       (lib.cmakeFeature "LLDB_CODESIGN_IDENTITY" "") # codesigning makes nondeterministic
     ]
