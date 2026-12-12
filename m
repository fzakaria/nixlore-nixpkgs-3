From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mesh-llm: put vulkaninfo on the PATH of a Vulkan runtime
Date: Sat, 12 Dec 2026 08:51:57 +0000
Message-ID: <601200.patch.0b87b8f35944@nixpkgs.nixlore.dev>
In-Reply-To: <601200@nixpkgs.nixlore.dev>
References: <601200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601200/commits/0b87b8f3594432d0f5b9809e2b1551f9f53b512a
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212085157.0pdUAZ1SCEx1jNkoJliWfq_cI-CYOQNU5oWicNPfqqY@z>

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/me/mesh-llm/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/mesh-llm/package.nix b/pkgs/by-name/me/mesh-llm/package.nix
index 5615a267f128..5f69d88ea80e 100644
--- a/pkgs/by-name/me/mesh-llm/package.nix
+++ b/pkgs/by-name/me/mesh-llm/package.nix
@@ -20,6 +20,7 @@
   versionCheckHook,
   skippy-native-runtime,
   rocmPackages,
+  vulkan-tools,
   nixosTests,
   runCommand,
 
@@ -79,8 +80,11 @@ let
   };
 
   # Programs mesh-llm runs to detect GPUs: rocm-smi reports the AMD GPUs and their VRAM.
+  # Without vulkaninfo, Skippy until Mesh-LLM/skippy#461 rejects a Vulkan runtime.
   # nvidia-smi comes with the NVIDIA driver instead.
-  runtimePrograms = lib.optionals (runtime.backend == "rocm") [ rocmPackages.rocm-smi ];
+  runtimePrograms =
+    lib.optionals (runtime.backend == "rocm") [ rocmPackages.rocm-smi ]
+    ++ lib.optionals (runtime.backend == "vulkan") [ vulkan-tools ];
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mesh-llm";
