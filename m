From: "Youser Nayme" <7685106-NeuralModder@users.noreply.gitlab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] neovim-unwrapped: fix `wasmSupport = true`
Date: Wed, 30 Dec 2026 15:54:04 +0000
Message-ID: <609483.patch.d96c4a7e8b17@nixpkgs.nixlore.dev>
In-Reply-To: <609483@nixpkgs.nixlore.dev>
References: <609483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609483/commits/d96c4a7e8b17b5da2d3f77bb7111735dc56fa053
X-GitHub-Login: NeuralModder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This new version updates the version expected to 48, which is the same
we currently provide, so this patch is not needed. We can add it back if
it's ever needed again.

Though, the checkPhase still fails, seems like it needs the wasm
treesitter modules.
---
 pkgs/by-name/ne/neovim-unwrapped/package.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
index 7129b9c375e2..41ff2121d5e1 100644
--- a/pkgs/by-name/ne/neovim-unwrapped/package.nix
+++ b/pkgs/by-name/ne/neovim-unwrapped/package.nix
@@ -195,14 +195,8 @@ stdenv.mkDerivation (
     ];
 
     postPatch =
-      lib.optionalString wasmSupport ''
-        substituteInPlace src/nvim/CMakeLists.txt \
-          --replace-fail \
-            'find_package(Wasmtime 36.0 EXACT REQUIRED)' \
-            'find_package(Wasmtime REQUIRED)'
-      ''
       # nvim --version output retains compilation flags and references to build tools
-      + lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
         sed -i runtime/CMakeLists.txt \
           -e "s|\".*/bin/nvim|\${stdenv.hostPlatform.emulator buildPackages} &|g"
         sed -i src/nvim/po/CMakeLists.txt \
