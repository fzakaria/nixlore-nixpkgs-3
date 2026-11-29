From: "Birk Skyum" <birk.skyum@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fastrpc: init at 1.0.10
Date: Sun, 29 Nov 2026 21:15:38 +0000
Message-ID: <595228.patch.401aae3605d5@nixpkgs.nixlore.dev>
In-Reply-To: <595228@nixpkgs.nixlore.dev>
References: <595228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595228/commits/401aae3605d52d57f30bb70d29480aeb9047d594
X-GitHub-Login: birkskyum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129211538.0FzaQKz5FsSY0PDEF3Q1Y-EmZlb6c-0LdB2JQWTRIc8@z>

Assisted-by: Antigravity (Gemini 4 Neon)
Assisted-by: Codex (GPT-6.3 Astra)
---
 pkgs/by-name/fa/fastrpc/package.nix | 138 ++++++++++++++++++++++++++++
 1 file changed, 138 insertions(+)
 create mode 100644 pkgs/by-name/fa/fastrpc/package.nix

diff --git a/pkgs/by-name/fa/fastrpc/package.nix b/pkgs/by-name/fa/fastrpc/package.nix
new file mode 100644
index 000000000000..5a70752ed44c
--- /dev/null
+++ b/pkgs/by-name/fa/fastrpc/package.nix
@@ -0,0 +1,138 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  autoreconfHook,
+  pkg-config,
+  acl,
+  libbsd,
+  libyaml,
+  runCommandCC,
+  runtimeShell,
+  udevCheckHook,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fastrpc";
+  version = "1.0.10";
+
+  src = fetchFromGitHub {
+    owner = "qualcomm";
+    repo = "fastrpc";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jW8AwGBOcBpFfNKdDCoQG54sJUVGhL1j41xtklP8xj8=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  patches = [
+    # Escape shell expansions in udev PROGRAM rules (dmfrpro, qualcomm/fastrpc#441).
+    (fetchpatch {
+      url = "https://github.com/qualcomm/fastrpc/commit/33e3a2dd684451722f313b152d547bd199254267.patch";
+      hash = "sha256-/l5sFYZgl3EbzWsWt6/eahWKvk5gSKGGmCPLzC8BgDM=";
+    })
+    # Make the firmware directory configurable for healthcheck (dmfrpro, qualcomm/fastrpc#443).
+    (fetchpatch {
+      url = "https://github.com/qualcomm/fastrpc/commit/97da5d8ecd00134462984a8d12b57e4c263678eb.patch";
+      hash = "sha256-pSjDUDMlPmRlhLPxYS4t0JgK9u14bmJPcgiI8ckCcGM=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    udevCheckHook
+  ];
+
+  buildInputs = [
+    libbsd
+    libyaml
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  postPatch = ''
+    substituteInPlace files/60-fastrpc.rules \
+      --replace-fail "/bin/setfacl" "${lib.getExe' acl "setfacl"}" \
+      --replace-fail "/bin/sh" "${runtimeShell}"
+  '';
+
+  preAutoreconf = ''
+    mkdir -p m4
+  '';
+
+  configureFlags = [
+    "--sbindir=${placeholder "out"}/bin"
+    "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
+    "--with-udevrulesdir=${placeholder "out"}/lib/udev/rules.d"
+    "--with-sysusersdir=${placeholder "out"}/lib/sysusers.d"
+    "--with-config-base-dir=/etc/qcom"
+    "--with-firmware-base-dir=/run/current-system/firmware"
+  ];
+
+  enableParallelBuilding = true;
+
+  # Install the Hexagon test payloads after host ELF fixups. They have no
+  # section headers and cannot be processed by patchelf.
+  installFlags = [ "nobase_dist_testdsp_DATA=" ];
+
+  postFixup = ''
+    make -C test install-nobase_dist_testdspDATA
+
+    # Daemons dlopen their listeners. The test plugins must resolve
+    # libcdsprpc.so.1 themselves since RUNPATH is not inherited.
+    patchelf --add-rpath "$out/lib" "$out"/bin/*dsprpcd "$out"/lib/fastrpc_test/*.so
+  '';
+
+  doInstallCheck = true;
+
+  passthru = {
+    tests.consumer =
+      runCommandCC "fastrpc-consumer"
+        {
+          buildInputs = [ finalAttrs.finalPackage ];
+          strictDeps = true;
+        }
+        ''
+          cat > test.c <<'EOF'
+          #include <fastrpc/remote.h>
+          #include <fastrpc/rpcmem.h>
+
+          int main(void) {
+            // Ordinary stack memory has no DMA buffer file descriptor.
+            int local;
+            return rpcmem_to_fd(&local) != -1;
+          }
+          EOF
+          for lib in adsprpc cdsprpc sdsprpc; do
+            $CC test.c -l"$lib" -o test
+            ${lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) "./test"}
+          done
+          touch "$out"
+        '';
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Qualcomm FastRPC libraries, DSP RPC daemons, and tools for Hexagon DSPs";
+    homepage = "https://github.com/qualcomm/fastrpc";
+    changelog = "https://github.com/qualcomm/fastrpc/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode # AArch64 and Hexagon test libraries
+    ];
+    maintainers = with lib.maintainers; [
+      birkskyum
+      dmfrpro
+    ];
+    platforms = [ "aarch64-linux" ];
+    mainProgram = "fastrpc-healthcheck";
+  };
+})
