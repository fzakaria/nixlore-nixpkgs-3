From: "Wulfsta" <wulfstawulfsta@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radiance: init at 2.12.1
Date: Wed, 23 Dec 2026 08:29:52 +0000
Message-ID: <606316.patch.dd9076d9da6e@nixpkgs.nixlore.dev>
In-Reply-To: <606316@nixpkgs.nixlore.dev>
References: <606316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606316/commits/dd9076d9da6ec68be998a20f6484582bf0d3fb26
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radiance-rocm/package.nix | 60 +++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/ra/radiance-rocm/package.nix

diff --git a/pkgs/by-name/ra/radiance-rocm/package.nix b/pkgs/by-name/ra/radiance-rocm/package.nix
new file mode 100644
index 000000000000..03513da9aa50
--- /dev/null
+++ b/pkgs/by-name/ra/radiance-rocm/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  cmake,
+  fetchFromCodeberg,
+  stdenv,
+  ninja,
+  ffmpeg,
+
+  rocmPackages,
+  rocmGpuTargets ? rocmPackages.clr.localGpuTargets or rocmPackages.clr.gpuTargets,
+
+  pkg-config,
+  openssl,
+}:
+let
+  rocmBuildInputs = with rocmPackages; [
+    clr
+    hipblas
+    rocblas
+  ];
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "radiance-rocm";
+  version = "2.12.1";
+
+  src = fetchFromCodeberg {
+    owner = "StillDeadcode";
+    repo = "radiance";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9y10mNkCSqItmXtBs9gO/j9isL4nOSxjZLMnvlPtiWw=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    ffmpeg
+    openssl
+  ]
+  ++ rocmBuildInputs;
+
+  # inkling2.cpp fails without this
+  hardeningDisable = [ "format" ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "RAD_GPU_TARGETS" (builtins.concatStringsSep ";" rocmGpuTargets))
+  ];
+
+  meta = {
+    description = "Radiance is a modular inference engine for AMD accelerators and x86 cpus";
+    homepage = "https://codeberg.org/StillDeadcode/radiance";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ wulfsta ];
+    mainProgram = "radiance";
+    platforms = lib.platforms.linux;
+  };
+})
