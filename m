From: "Wulfsta" <wulfstawulfsta@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radiance: init at 2.13.0
Date: Wed, 23 Dec 2026 08:29:52 +0000
Message-ID: <606316.patch.643c59f899b6@nixpkgs.nixlore.dev>
In-Reply-To: <606316@nixpkgs.nixlore.dev>
References: <606316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606316/commits/643c59f899b64df60c6938a0c9c2629ac30ededf
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223082952.mxYiO1dneDMUvfET2OTOWqb4Lh7p-jFTV57GJmROZ1M@z>

---
 pkgs/by-name/ra/radiance/package.nix | 110 +++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix           |   1 -
 2 files changed, 110 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ra/radiance/package.nix

diff --git a/pkgs/by-name/ra/radiance/package.nix b/pkgs/by-name/ra/radiance/package.nix
new file mode 100644
index 000000000000..7b360ee68e6d
--- /dev/null
+++ b/pkgs/by-name/ra/radiance/package.nix
@@ -0,0 +1,110 @@
+{
+  lib,
+  cmake,
+  ctestCheckHook,
+  fetchFromCodeberg,
+  ninja,
+  pkg-config,
+  stdenv,
+  nix-update-script,
+
+  rocmPackages,
+  rocmGpuTargets ? rocmPackages.clr.localGpuTargets or rocmPackages.clr.gpuTargets,
+
+  ffmpeg,
+  openssl,
+}:
+let
+  # Supported targets extracted from upstream README
+  # https://codeberg.org/StillDeadcode/radiance
+  radianceGpuTargets = lib.forEach [
+    "906"
+    "908"
+    "1030"
+    "1036"
+    "1100"
+    "1101"
+    "1102"
+    "1103"
+    "1150"
+    "1151"
+    "1200"
+    "1201"
+  ] (target: "gfx${target}");
+  supportedRocmGpuTargets = lib.intersectLists radianceGpuTargets rocmGpuTargets;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "radiance";
+  version = "2.13.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromCodeberg {
+    owner = "StillDeadcode";
+    repo = "radiance";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+DkdqbSM3W1IE6OpLheOSNMEgH/OHmC/tN8PuxfT7ZQ=";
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
+    rocmPackages.clr
+  ];
+
+  # inkling2.cpp fails without this
+  hardeningDisable = [ "format" ];
+
+  env = {
+    ROCM_PATH = "${rocmPackages.clr}/bin";
+  };
+
+  cmakeFlags = [
+    (lib.cmakeFeature "RAD_GPU_TARGETS" (builtins.concatStringsSep ";" supportedRocmGpuTargets))
+    (lib.cmakeFeature "CMAKE_HIP_COMPILER" "${rocmPackages.clr.hipClangPath}/clang++")
+  ];
+
+  doCheck = true;
+  dontUseNinjaCheck = true;
+
+  nativeCheckInputs = [
+    ctestCheckHook
+  ];
+
+  # Extracted from the upstream build script
+  # https://codeberg.org/StillDeadcode/radiance/src/tag/v2.13.0/build.sh#L56
+  ctestFlags = [
+    "-L"
+    "^fast$"
+    "--no-tests=error"
+  ];
+
+  disabledTests = [
+    # Hardware dependent tests?
+    "sched_test"
+    "gbnf_test_shard2"
+    "runtime_test"
+    "avx_check"
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Radiance is a modular inference engine for AMD accelerators and x86 cpus";
+    homepage = "https://codeberg.org/StillDeadcode/radiance";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ wulfsta ];
+    mainProgram = "radiance";
+    platforms = lib.platforms.linux;
+    broken = supportedRocmGpuTargets == [ ];
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8a448c55f878..1022e6e73bf8 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2488,7 +2488,6 @@ mapAliases {
   r128gain = throw "'r128gain' has been removed. Use 'rsgain' instead."; # Added 2026-09-04
   ra-multiplex = lib.warnOnInstantiate "'ra-multiplex' has been renamed to/replaced by 'lspmux'" lspmux; # Added 2025-10-27
   rabbit = throw "'rabbit' has been renamed to/replaced by 'rabbit-ng'"; # Added 2026-02-18
-  radiance = throw "'radiance' has been removed as it was broken for a long time"; # Added 2026-01-02
   radicale3 = throw "'radicale3' has been renamed to/replaced by 'radicale'"; # Converted to throw 2025-10-27
   ragnarwm = throw "'ragnarwm' has been removed as it was broken"; # Added 2026-04-21
   railway-travel = throw "'railway-travel' has been renamed to/replaced by 'diebahn'"; # Converted to throw 2025-10-27
