From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] lean4: respect NIX_BUILD_CORES during build
Date: Thu, 12 Nov 2026 23:14:39 +0000
Message-ID: <587419.patch.107b929093bd@nixpkgs.nixlore.dev>
In-Reply-To: <587419@nixpkgs.nixlore.dev>
References: <587419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587419/commits/107b929093bd83ce86870a5ba10a7dcbfdb072b2
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261112231439.g8onQwNpLjO5FrBZ2UdbJHwmH0KjqTsSzKtgWnj8GuY@z>

The stage1 build is handled in part by the lake and lean executables
from the stage0 build.

Without specifying LEAN_NUM_THREADS, the build uses as many threads as
it can get away with:
https://lean-lang.org/doc/reference/latest/IO/Tasks-and-Threads/#LEAN_NUM_THREADS

> The Lean runtime maintains a thread pool for running tasks. The size
> of the thread pool is determined by the environment variable
> LEAN_NUM_THREADS if it is set, or by the number of logical processors
> on the current machine otherwise.
---
 pkgs/by-name/le/lean4/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/le/lean4/package.nix b/pkgs/by-name/le/lean4/package.nix
index a3fddc17849f..e9a8ef1df022 100644
--- a/pkgs/by-name/le/lean4/package.nix
+++ b/pkgs/by-name/le/lean4/package.nix
@@ -108,6 +108,14 @@ stdenv.mkDerivation (finalAttrs: {
     "-DLEAN_PLATFORM_TARGET=${stdenv.hostPlatform.config}"
   ];
 
+  preBuild = ''
+    if [ -z "$enableParallelBuilding" ]; then
+      export LEAN_NUM_THREADS=1
+    else
+      export LEAN_NUM_THREADS=$NIX_BUILD_CORES
+    fi
+  '';
+
   postFixup = ''
     # Replace the installed copy of `leantar` with a symlink.
     ln -sf ${leangz}/bin/leantar $out/bin/leantar
