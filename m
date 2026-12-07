From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 65/67] rocmPackages_10.rccl: add rdma-core reference
Date: Mon, 07 Dec 2026 13:05:51 +0000
Message-ID: <598757.patch.e9d2c51f2bf9@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/e9d2c51f2bf9199092857082515118c0a1e041a9
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130551.TBApNX11Iwb24hcejqoKwcHEbGpQtPGpfwRP8XKAIF8@z>

Ported https://github.com/NixOS/nixpkgs/pull/597498 to rocmPackages_10
---
 pkgs/development/rocm-modules/10/rccl/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/rocm-modules/10/rccl/default.nix b/pkgs/development/rocm-modules/10/rccl/default.nix
index 46019b1f2b3d..9ac54dc953d3 100644
--- a/pkgs/development/rocm-modules/10/rccl/default.nix
+++ b/pkgs/development/rocm-modules/10/rccl/default.nix
@@ -19,6 +19,7 @@
   rocprofiler,
   rocprofiler-register,
   autoPatchelfHook,
+  rdma-core,
   buildTests ? false,
   gpuTargets ? (clr.localGpuTargets or [ ]),
   # for passthru.tests
@@ -78,6 +79,11 @@ stdenv.mkDerivation (finalAttrs: {
     autoPatchelfHook # ASAN doesn't add rpath without this
   ];
 
+  # libibverbs, libmlx5 and libionic are dlopen'd rather than DT_NEEDED, so they would not reach
+  # the runpath. Losing them is quiet: RCCL logs at INFO and falls back to the socket transport.
+  # (autoPatchelfHook only applies runtimeDependencies to executables)
+  appendRunpaths = [ "${lib.getLib rdma-core}/lib" ];
+
   buildInputs = [
     rocm-smi
     fmt
