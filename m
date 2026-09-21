From: "Ari Sosnovsky" <ariel@sosnovsky.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/ds4: Addressing SuperSandro2000 comments
Date: Mon, 21 Sep 2026 00:10:40 +0000
Message-ID: <565378.patch.09fd31d397f5@nixpkgs.nixlore.dev>
In-Reply-To: <565378@nixpkgs.nixlore.dev>
References: <565378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565378/commits/09fd31d397f5bff08e45f6da9ceb9bc919a41f7b
X-GitHub-Login: asosnovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260921001040.zoo57bSKPCvgBa7mV_MWLdm43oguUK_TrRxOlcmFQJE@z>

---
 nixos/modules/services/misc/ds4.nix | 260 +++++++++++-----------------
 pkgs/by-name/ds/ds4/package.nix     |  84 ++++-----
 2 files changed, 137 insertions(+), 207 deletions(-)

diff --git a/nixos/modules/services/misc/ds4.nix b/nixos/modules/services/misc/ds4.nix
index 0af11617f00b..49d0af664169 100644
--- a/nixos/modules/services/misc/ds4.nix
+++ b/nixos/modules/services/misc/ds4.nix
@@ -7,27 +7,23 @@
 
 let
   cfg = config.services.ds4;
-  staticUser = cfg.user != null && cfg.group != null;
 
-  # Build the ds4-server command line from options.
   serverArgs =
     with cfg;
     lib.concatStringsSep " " (
-      lib.filter (x: x != "") [
+      [
         "-m ${lib.escapeShellArg model}"
-
         "--host ${host}"
         "--port ${toString port}"
-
-        (lib.optionalString (ctx != null) "--ctx ${toString ctx}")
-        (lib.optionalString (threads != null) "--threads ${toString threads}")
-        (lib.optionalString (batchSize != null) "--batch-size ${toString batchSize}")
-        (lib.optionalString (kvDiskDir != null) "--kv-disk-dir ${lib.escapeShellArg kvDiskDir}")
-        (lib.optionalString (kvDiskSpaceMb != null) "--kv-disk-space-mb ${toString kvDiskSpaceMb}")
-        (lib.optionalString noKvOffload "--no-kv-offload")
-        (lib.optionalString cors "--cors")
-        (lib.optionalString (gpuDeviceIds != null) "--gpu ${lib.escapeShellArg gpuDeviceIds}")
       ]
+      ++ lib.optional (ctx != null) "--ctx ${toString ctx}"
+      ++ lib.optional (threads != null) "--threads ${toString threads}"
+      ++ lib.optional (batchSize != null) "--batch-size ${toString batchSize}"
+      ++ lib.optional (kvDiskDir != null) "--kv-disk-dir ${lib.escapeShellArg kvDiskDir}"
+      ++ lib.optional (kvDiskSpaceMb != null) "--kv-disk-space-mb ${toString kvDiskSpaceMb}"
+      ++ lib.optional noKvOffload "--no-kv-offload"
+      ++ lib.optional cors "--cors"
+      ++ lib.optional (gpuDeviceIds != null) "--gpu ${lib.escapeShellArg gpuDeviceIds}"
     );
 in
 {
@@ -43,36 +39,25 @@ in
         - `ds4-rocm`: ROCm build (AMD GPUs, e.g. Strix Halo)
         - `ds4-cuda`: CUDA build (NVIDIA GPUs)
 
-        The GPU variants are compiled for a specific GPU arch (see the package
-        `cudaArch`/`rocmArch` options) and must be built on a machine carrying
-        the matching toolchain.
+        Each GPU variant targets a single architecture. `ds4-rocm` defaults to
+        `gfx1151` (Strix Halo), and `ds4-cuda` uses the first architecture in
+        `cudaPackages.flags.realArches`. To build for another GPU, use an override
+        such as `pkgs.ds4-rocm.override { rocmArch = "gfx1100"; }` or
+        `pkgs.ds4-cuda.override { cudaArch = "sm_120"; }`. Builds can run on a
+        machine without a GPU.
       '';
     };
 
     user = lib.mkOption {
-      type = lib.types.nullOr lib.types.str;
-      default = null;
-      example = "ds4";
-      description = ''
-        User account under which to run ds4-server. Defaults to
-        [DynamicUser](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#DynamicUser=)
-        when set to `null`.
-
-        The user will automatically be created when set to a non-null value.
-      '';
+      type = lib.types.str;
+      default = "ds4";
+      description = "User account under which ds4-server runs. The default account is created automatically.";
     };
 
     group = lib.mkOption {
-      type = lib.types.nullOr lib.types.str;
-      default = cfg.user;
-      defaultText = lib.literalExpression "config.services.ds4.user";
-      example = "ds4";
-      description = ''
-        Group under which to run ds4-server. Only used when `services.ds4.user`
-        is set.
-
-        The group will automatically be created when set to a non-null value.
-      '';
+      type = lib.types.str;
+      default = "ds4";
+      description = "Group under which ds4-server runs. The default group is created automatically.";
     };
 
     model = lib.mkOption {
@@ -98,31 +83,25 @@ in
       description = "Maximum context length (number of tokens).";
       default = 100000;
       example = 100000;
-      type = lib.types.nullOr lib.types.int;
+      type = lib.types.nullOr lib.types.ints.positive;
     };
 
     threads = lib.mkOption {
       description = "Number of inference threads (default: CPU core count).";
       default = null;
       example = 16;
-      type = lib.types.nullOr lib.types.int;
+      type = lib.types.nullOr lib.types.ints.positive;
     };
 
     batchSize = lib.mkOption {
       description = "Token batch size for prompt processing.";
       default = null;
       example = 512;
-      type = lib.types.nullOr lib.types.int;
+      type = lib.types.nullOr lib.types.ints.positive;
     };
 
     kvDiskDir = lib.mkOption {
-      description = ''
-        Directory for KV cache disk offloading (persists across restarts).
-
-        With the default dynamic user, this must be a subdirectory of
-        `/var/lib/ds4` (created automatically); a `user`/`group` must be set to
-        use an arbitrary path.
-      '';
+      description = "Directory for KV cache disk offloading (persists across restarts).";
       default = null;
       example = "/var/lib/ds4/kv";
       type = lib.types.nullOr lib.types.str;
@@ -132,7 +111,7 @@ in
       description = "Maximum disk space for KV cache offloading in MB.";
       default = null;
       example = 8192;
-      type = lib.types.nullOr lib.types.int;
+      type = lib.types.nullOr lib.types.ints.positive;
     };
 
     noKvOffload = lib.mkOption {
@@ -148,7 +127,7 @@ in
     };
 
     gpuDeviceIds = lib.mkOption {
-      description = "GPU device IDs for multi-GPU inference (e.g. '0,1').";
+      description = "Comma-separated list of GPU device IDs to use for multi-GPU inference.";
       default = null;
       example = "0,1";
       type = lib.types.nullOr lib.types.str;
@@ -175,15 +154,6 @@ in
       type = lib.types.bool;
     };
 
-    autoStart = lib.mkOption {
-      description = ''
-        Whether to start ds4-server automatically at boot.
-        Set to false to only start it on demand via `systemctl start ds4-server`.
-      '';
-      default = true;
-      type = lib.types.bool;
-    };
-
     extraArgs = lib.mkOption {
       description = "Additional arguments to append to the ds4-server command line.";
       default = [ ];
@@ -194,19 +164,6 @@ in
       ];
       type = lib.types.listOf lib.types.str;
     };
-
-    extraServiceConfig = lib.mkOption {
-      description = "Extra systemd service unit config (e.g. SupplementaryGroups, TimeoutStopSec).";
-      default = { };
-      example = {
-        SupplementaryGroups = [
-          "render"
-          "video"
-        ];
-        TimeoutStopSec = 120;
-      };
-      type = lib.types.attrsOf lib.types.anything;
-    };
   };
 
   config = lib.mkIf cfg.enable {
@@ -215,105 +172,98 @@ in
         assertion = cfg.model != "";
         message = "services.ds4: `model` must be set to a GGUF file path.";
       }
-      {
-        assertion = cfg.kvDiskDir == null || staticUser || lib.hasPrefix "/var/lib/ds4" cfg.kvDiskDir;
-        message = ''
-          services.ds4: with the default dynamic user, `kvDiskDir` must be inside
-          `/var/lib/ds4` (e.g. `/var/lib/ds4/kv`); set `services.ds4.user`/`group`
-          to use an arbitrary path.
-        '';
-      }
     ];
 
-    # Ensure the ds4 package is available in the system closure (for manual use).
+    users.users.ds4 = lib.mkIf (cfg.user == "ds4") {
+      isSystemUser = true;
+      group = cfg.group;
+      extraGroups = [ "render" ];
+      home = "/var/lib/ds4";
+    };
+    users.groups.ds4 = lib.mkIf (cfg.group == "ds4") { };
+
     environment.systemPackages = [ cfg.package ];
 
     systemd.services.ds4-server = {
       description = "ds4-server — DwarfStar local inference HTTP API";
-      documentation = [
-        "https://github.com/antirez/ds4"
-        "https://github.com/antirez/ds4#readme"
-      ];
+      documentation = [ "https://github.com/antirez/ds4" ];
 
       after = [ "network-online.target" ];
       wants = [ "network-online.target" ];
-      wantedBy = lib.optionals cfg.autoStart [ "multi-user.target" ];
+      wantedBy = [ "multi-user.target" ];
 
       environment = cfg.environment;
 
-      serviceConfig =
-        lib.optionalAttrs staticUser {
-          User = cfg.user;
-          Group = cfg.group;
-        }
-        // {
-          Type = "exec";
-          DynamicUser = true;
-          ExecStart = "${cfg.package}/bin/ds4-server ${serverArgs} ${lib.escapeShellArgs cfg.extraArgs}";
-          WorkingDirectory = "/var/lib/ds4";
-          StateDirectory = [ "ds4" ];
-          ReadWritePaths = [ "/var/lib/ds4" ] ++ lib.optionals (cfg.kvDiskDir != null) [ cfg.kvDiskDir ];
-
-          Restart = "on-failure";
-          RestartSec = 10;
-          StartLimitBurst = 3;
-
-          CapabilityBoundingSet = [ "" ];
-          DeviceAllow = [
-            # CUDA
-            # https://docs.nvidia.com/dgx/pdf/dgx-os-5-user-guide.pdf
-            "char-nvidiactl"
-            "char-nvidia-caps"
-            "char-nvidia-frontend"
-            "char-nvidia-uvm"
-            # ROCm
-            "char-drm"
-            "char-fb"
-            "char-kfd"
-            # WSL (Windows Subsystem for Linux)
-            "/dev/dxg"
-          ];
-          DevicePolicy = "closed";
-          LockPersonality = true;
-          MemoryDenyWriteExecute = true;
-          NoNewPrivileges = true;
-          PrivateDevices = false; # hides acceleration devices
-          PrivateTmp = true;
-          PrivateUsers = true;
-          ProcSubset = "all"; # /proc/meminfo
-          ProtectClock = true;
-          ProtectControlGroups = true;
-          ProtectHome = true;
-          ProtectHostname = true;
-          ProtectKernelLogs = true;
-          ProtectKernelModules = true;
-          ProtectKernelTunables = true;
-          ProtectProc = "invisible";
-          ProtectSystem = "strict";
-          RemoveIPC = true;
-          RestrictNamespaces = true;
-          RestrictRealtime = true;
-          RestrictSUIDSGID = true;
-          RestrictAddressFamilies = [
-            "AF_INET"
-            "AF_INET6"
-            "AF_UNIX"
-          ];
-          SupplementaryGroups = [ "render" ]; # for rocm to access /dev/dri/renderD* devices
-          SystemCallArchitectures = "native";
-          SystemCallFilter = [
-            "@system-service @resources"
-            "~@privileged"
-          ];
-          UMask = "0077";
-        }
-        // cfg.extraServiceConfig;
+      serviceConfig = {
+        User = cfg.user;
+        Group = cfg.group;
+        Type = "exec";
+        ExecStart = "${cfg.package}/bin/ds4-server ${serverArgs} ${lib.escapeShellArgs cfg.extraArgs}";
+        WorkingDirectory = "/var/lib/ds4";
+        StateDirectory = [ "ds4" ];
+        ReadWritePaths = lib.optional (cfg.kvDiskDir != null) cfg.kvDiskDir;
+
+        Restart = "on-failure";
+        RestartSec = 10;
+        StartLimitBurst = 3;
+
+        CapabilityBoundingSet = [ "" ];
+        DeviceAllow = [
+          # CUDA
+          # https://docs.nvidia.com/dgx/pdf/dgx-os-5-user-guide.pdf
+          "char-nvidiactl"
+          "char-nvidia-caps"
+          "char-nvidia-frontend"
+          "char-nvidia-uvm"
+          # ROCm
+          "char-drm"
+          "char-fb"
+          "char-kfd"
+          # WSL (Windows Subsystem for Linux)
+          "/dev/dxg"
+        ];
+        DevicePolicy = "closed";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        PrivateDevices = false; # hides acceleration devices
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProcSubset = "all"; # /proc/meminfo
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        RemoveIPC = true;
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+        SupplementaryGroups = lib.optional (cfg.user != "ds4") "render";
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service @resources"
+          "~@privileged"
+        ];
+        UMask = "0077";
+      };
     };
 
-    systemd.tmpfiles.rules = lib.mkIf staticUser (
-      (lib.optional (cfg.kvDiskDir != null) "d ${cfg.kvDiskDir} 0700 ${cfg.user} ${cfg.group} - -")
-      ++ (lib.optional (lib.hasPrefix "/var/lib/ds4" cfg.model) "d /var/lib/ds4 0700 ${cfg.user} ${cfg.group} - -")
-    );
+    systemd.tmpfiles.settings."10-ds4" = lib.optionalAttrs (cfg.kvDiskDir != null) {
+      ${cfg.kvDiskDir}.d = {
+        inherit (cfg) user group;
+        mode = "0700";
+      };
+    };
 
     networking.firewall = lib.mkIf cfg.openFirewall { allowedTCPPorts = [ cfg.port ]; };
   };
diff --git a/pkgs/by-name/ds/ds4/package.nix b/pkgs/by-name/ds/ds4/package.nix
index 86a448af55f4..2c6642822bea 100644
--- a/pkgs/by-name/ds/ds4/package.nix
+++ b/pkgs/by-name/ds/ds4/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   makeWrapper,
   curl,
-  cacert,
   python3,
   rocmPackages,
   cudaPackages,
@@ -18,7 +17,7 @@
   # CUDA GPU arch, e.g. "sm_89". Defaults to the host platform's cudaPackages support
   cudaArch ? null,
 
-  # ROCm GPU target, e.g. "gfx1151". Defaults to the build host's detected GPU target
+  # ROCm GPU target, e.g. "gfx1151". Defaults to gfx1151 (Strix Halo).
   rocmArch ? null,
 }:
 
@@ -52,15 +51,6 @@ let
 
   rocmLibDirs = map (p: "${lib.getLib p}/lib") rocmInputs;
   rocmLinkFlags = lib.concatStringsSep " " (map (d: "-L${d} -Wl,-rpath,${d}") rocmLibDirs);
-  rocmIncludeFlags = lib.concatStringsSep " " (map (p: "-I${lib.getDev p}/include") rocmInputs);
-
-  cudaLibDirs = [
-    "${lib.getLib cudaPackages.cuda_cudart}/lib"
-    "${lib.getLib cudaPackages.libcublas}/lib"
-  ];
-  cudaLinkFlags = lib.concatStringsSep " " (
-    map (d: "-L${d} -Xlinker -rpath -Xlinker ${d}") cudaLibDirs
-  );
 
   resolvedCudaArch =
     if cudaArch != null then cudaArch else builtins.head (cudaPackages.flags.realArches or [ "sm_89" ]);
@@ -86,43 +76,34 @@ let
     .${backend};
 
   backendMakeFlags =
-    {
-      cpu = [ ];
-      rocm = [ "ROCM_ARCH=${resolvedRocmArch}" ];
-      cuda = [
-        "NVCC=${lib.getExe' cudaPackages.cuda_nvcc "nvcc"}"
-        "CUDA_HOME=${cudaPackages.cuda_nvcc}"
-        "CUDA_ARCH=${resolvedCudaArch}"
-      ];
-    }
-    .${backend};
-
-  backendMakeFlagsArray =
     {
       cpu = [ ];
       rocm = [
-        "ROCM_CFLAGS=-O3 -ffast-math -g -fno-finite-math-only -pthread -D__HIP_PLATFORM_AMD__ -Wno-unused-command-line-argument --offload-arch=${resolvedRocmArch} ${rocmIncludeFlags}"
+        "ROCM_ARCH=${resolvedRocmArch}"
+        # Keep the upstream Makefile flags and add the ROCm store paths. hipcc
+        # drives an unwrapped clang, so it needs explicit include paths and rpaths.
+        "ROCM_CFLAGS=-O3 -ffast-math -g -fno-finite-math-only -pthread -D__HIP_PLATFORM_AMD__ -Wno-unused-command-line-argument --offload-arch=$(ROCM_ARCH) ${
+          lib.concatMapStringsSep " " (p: "-I${lib.getDev p}/include") rocmInputs
+        }"
         "ROCM_LDLIBS=-lm -pthread ${rocmLinkFlags} -lhipblas -lhipblaslt -lrocblas"
       ];
       cuda = [
-        # Replace upstream's hardcoded paths with the nixpkgs cudart/cublas store paths.
-        "NVCCFLAGS=-O3 -g -lineinfo --use_fast_math $(NVCC_ARCH_FLAGS)${
-          lib.optionalString (marchFlag != "") " -Xcompiler ${marchFlag}"
-        } -Xcompiler -pthread"
-        "CUDA_LDLIBS=-lm -Xcompiler -pthread ${cudaLinkFlags} -lcudart -lcublas"
+        "NVCC=${lib.getExe' cudaPackages.cuda_nvcc "nvcc"}"
+        "CUDA_HOME=${cudaPackages.cuda_nvcc}"
+        "CUDA_ARCH=${resolvedCudaArch}"
       ];
     }
     .${backend};
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ds4" + lib.optionalString (backend != "cpu") "-${backend}";
-  version = "0-unstable-2026-09-16";
+  version = "0-unstable-2026-11-03";
 
   src = fetchFromGitHub {
     owner = "antirez";
     repo = "ds4";
-    rev = "8db1d1d155cb0400a86a86b9c62d0defb3a6148b";
-    hash = "sha256-d0TRJH5/cNlDrgJy2i9eEUuSAlnka0BvxDXlXIwMwrE=";
+    rev = "b3f50180ec2c7324892be1f50bc83555ccb8d5e7";
+    hash = "sha256-XccxnYqo33w1mNZNAMFx/rdPhO57lxQ/oKPGSyxzh0E=";
   };
 
   __structuredAttrs = true;
@@ -143,39 +124,41 @@ stdenv.mkDerivation (finalAttrs: {
       cudaPackages.libcublas
     ];
 
-  makeFlags = [ "NATIVE_CPU_FLAG=${marchFlag}" ] ++ backendMakeFlags ++ backendMakeFlagsArray;
+  postPatch = lib.optionalString (backend == "cuda") ''
+    # The linker wrapper finds cudart and cublas through buildInputs.
+    # nvcc needs -Xcompiler for NATIVE_CPU_FLAG only when a CPU target is set.
+    substituteInPlace Makefile \
+      --replace-fail ' -L$(CUDA_HOME)/targets/sbsa-linux/lib -L$(CUDA_HOME)/lib64' "" \
+      --replace-fail '-Xcompiler $(NATIVE_CPU_FLAG) ' '$(if $(strip $(NATIVE_CPU_FLAG)),-Xcompiler $(NATIVE_CPU_FLAG) )'
+  '';
+
+  makeFlags = [ "NATIVE_CPU_FLAG=${marchFlag}" ] ++ backendMakeFlags;
   buildFlags = [ buildTarget ];
 
-  # CPU-runnable tests only; the GPU variants are validated on real hardware.
   doCheck = backend == "cpu";
-  checkPhase = ''
-    runHook preCheck
-    local flagsArray=()
-    concatTo flagsArray makeFlags
-    make "''${flagsArray[@]}" tests/test_layer_pack tests/test_gpu_args q4k-dot-test mxfp4-dot-test
+  # Upstream's full test target links GPU tests with nvcc on Linux.
+  checkTarget = "tests/test_layer_pack tests/test_gpu_args q4k-dot-test mxfp4-dot-test";
+  postCheck = ''
     ./tests/test_layer_pack
     ./tests/test_gpu_args
     ./ds4-eval --self-test-extractors
-    runHook postCheck
   '';
 
   installPhase = ''
     runHook preInstall
     install -Dm755 -t "$out/bin" ds4 ds4-server ds4-bench ds4-eval ds4-agent
+    install -Dm644 -t "$out/libexec/ds4" gguf-tools/merge_deepseek41_shards.py
 
-    # Wrap upstream's GGUF downloader as `ds4-download-model`, patching its
-    # project-root detection to use $DS4_HOME (default: cwd) instead of the
-    # read-only store path that `dirname $0` resolves to.
+    # Upstream downloads beside the installed script in the read-only store.
+    # Use $DS4_HOME, falling back to the working directory.
     install -Dm755 download_model.sh "$out/bin/ds4-download-model"
     substituteInPlace "$out/bin/ds4-download-model" \
       --replace-fail 'ROOT=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)' 'ROOT=''${DS4_HOME:-$PWD}' \
+      --replace-fail '$ROOT/gguf-tools/merge_deepseek41_shards.py' "$out/libexec/ds4/merge_deepseek41_shards.py" \
       --replace-warn './download_model.sh' 'ds4-download-model'
     runHook postInstall
   '';
 
-  # `ds4-download-model` shells out to curl (and optionally the `hf` CLI for the
-  # huge PRO files); make curl available and point it at a CA bundle if the
-  # environment doesn't already set one.
   postFixup = ''
     wrapProgram "$out/bin/ds4-download-model" \
       --prefix PATH : ${
@@ -183,12 +166,10 @@ stdenv.mkDerivation (finalAttrs: {
           curl
           pythonEnv
         ]
-      } \
-      --set-default SSL_CERT_FILE ${cacert}/etc/ssl/certs/ca-bundle.crt
+      }
   '';
 
-  # Only the CPU variant is guaranteed to run without a GPU/device present, so
-  # restrict the smoke check to it. GPU variants are validated on real hardware.
+  # Only the CPU variant can run without a GPU
   doInstallCheck = backend == "cpu";
   installCheckPhase = ''
     runHook preInstallCheck
@@ -196,8 +177,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstallCheck
   '';
 
-  # Keep the package current automatically: upstream has no releases, so the
-  # r-ryantm update bot bumps the pin to the latest `main` commit on every run.
+  # Upstream does not make releases.
   passthru.updateScript = unstableGitUpdater {
     branch = "main";
     hardcodeZeroVersion = true;
