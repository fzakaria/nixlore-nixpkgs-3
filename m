From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.cutlass: fix CMake 4.5 FindCUDAToolkit alias regression
Date: Wed, 16 Dec 2026 08:48:27 +0000
Message-ID: <603108.patch.730639987777@nixpkgs.nixlore.dev>
In-Reply-To: <603108@nixpkgs.nixlore.dev>
References: <603108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603108/commits/730639987777eaddbfb2c132e46c51cad4bde9eb
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CMake 4.5 changed FindCUDAToolkit so that the CUDA:: targets are now
aliases of the new CUDAToolkit:: targets, rather than imported targets
themselves. Since CMake forbids creating an alias that points at another
alias, the _CUDA_Prepend.cmake block added by postPatch fails to
configure:

```
  add_library cannot create ALIAS for target "cudart" because target
  "CUDA::cudart" is itself an ALIAS.
```

Fix this by preferring the CUDAToolkit:: target if it exists and falling
back to the older CUDA:: target for older CMake versions that only
define those.
---
 pkgs/development/cuda-modules/packages/cutlass.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cutlass.nix b/pkgs/development/cuda-modules/packages/cutlass.nix
index 52d99e99c7eb..fcbf2f634240 100644
--- a/pkgs/development/cuda-modules/packages/cutlass.nix
+++ b/pkgs/development/cuda-modules/packages/cutlass.nix
@@ -83,11 +83,14 @@ backendStdenv.mkDerivation (finalAttrs: {
       cat > ./_CUDA_Prepend.cmake <<'EOF'
       find_package(CUDAToolkit REQUIRED)
       foreach(_target cudart cuda_driver nvrtc)
-        if (NOT TARGET CUDA::''${_target})
+        if (TARGET CUDAToolkit::''${_target})
+          add_library(''${_target} ALIAS CUDAToolkit::''${_target})
+        elseif (TARGET CUDA::''${_target})
+          add_library(''${_target} ALIAS CUDA::''${_target})
+        else()
           message(FATAL_ERROR "''${_target} Not Found")
         endif()
         message(STATUS "''${_target} library: ''${CUDA_''${_target}_LIBRARY}")
-        add_library(''${_target} ALIAS CUDA::''${_target})
       endforeach()
       EOF
       cat ./_CUDA_Prepend.cmake ./_CUDA_Append.cmake > ./CUDA.cmake
