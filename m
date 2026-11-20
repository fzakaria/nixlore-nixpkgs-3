From: "Andreas Wendleder" <andreas.wendleder@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.litex: init at 2026.08
Date: Fri, 20 Nov 2026 02:45:34 +0000
Message-ID: <590718.patch.84c1ff858637@nixpkgs.nixlore.dev>
In-Reply-To: <590718@nixpkgs.nixlore.dev>
References: <590718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590718/commits/84c1ff858637aa61c30f41aba806c0ed2897f946
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LiteX, the framework litedram, liteeth and the other LiteX cores build
on. Adapted from the recipe in NixOS/nixpkgs#480895 at the current
release; its patches touch only the SoC software build and no longer
apply. Tests that need LiteX's sister cores, a RISC-V toolchain, git,
/bin/bash or OpenOCD are disabled.

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_015ELuVQnxYfvRGHKgZVYXSZ
---
 .../python-modules/litex/default.nix          | 100 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 102 insertions(+)
 create mode 100644 pkgs/development/python-modules/litex/default.nix

diff --git a/pkgs/development/python-modules/litex/default.nix b/pkgs/development/python-modules/litex/default.nix
new file mode 100644
index 000000000000..f083051724ae
--- /dev/null
+++ b/pkgs/development/python-modules/litex/default.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  migen,
+  packaging,
+  pyserial,
+  requests,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "litex";
+  version = "2026.08";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "enjoy-digital";
+    repo = "litex";
+    tag = finalAttrs.version;
+    hash = "sha256-Z2QK3EvzZ/EypPzrOwhshInDXnDzG329p3+umkZpNX0=";
+  };
+
+  # The darwin sandbox shares /tmp between build users.
+  postPatch = ''
+    substituteInPlace test/build/test_gowin_toolchain.py \
+      --replace-fail \
+        '"/tmp/test_apicula_gw5"' \
+        'os.path.join(tempfile.gettempdir(), "test_apicula_gw5")'
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    migen
+    packaging
+    pyserial
+    requests
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  # migen keeps every named object alive, which takes the test suite past 10 GB.
+  preCheck = ''
+    cat > test/conftest.py <<EOF
+    from migen.fhdl import tracer
+
+    def pytest_runtest_teardown(item):
+        tracer.classname_to_objs.clear()
+    EOF
+  '';
+
+  disabledTestPaths = [
+    # Need amaranth, LiteX's sister cores (which depend on litex), a RISC-V toolchain,
+    # a simulator, git, /bin/bash or OpenOCD.
+    "test/hdl/test_amaranth2v_converter.py"
+    "test/soc/test_cpu_gowin_ae350_native.py"
+    "test/soc/test_integration.py"
+    "test/tools/test_litex_setup.py"
+    "test/tools/test_litex_release.py"
+    "test/tools/test_jtag_uart.py"
+    "test/build/test_build_bundle.py::TestBuildBundle::test_remote_build_works_with_local_fake_transport"
+    "test/build/test_efinix.py::test_load_efinity_env_sources_setup"
+    "test/build/test_sim_verilator.py::TestSimVerilatorUserHooks::test_generate_sim_variables_adds_extra_sources"
+    "test/cores/test_video.py::TestVideoFrameBufferHelpers::test_unsupported_dma_port_is_rejected"
+    "test/cores/test_video.py::TestVideoFrameBufferData::test_pixel_order_matches_across_dma_backends"
+    "test/soc/test_builder.py::TestBuilderGeneratedFiles::test_generate_includes_with_bios_writes_linker_files"
+    "test/soc/test_builder.py::TestBuilderGeneratedFiles::test_variables_contents_escapes_makefile_paths_and_validates_console"
+    "test/soc/test_cpu_gowin_ae350.py::TestGowinAE350::test_ethernet_buffers_do_not_overlap_csrs"
+    "test/soc/test_soc.py::TestSoCVideoFrameBuffer::test_native_sdram_port_is_read_only"
+    "test/soc/test_soc.py::TestSoC::test_spi_flash_exports_erase_geometry"
+    # Compiles C with -Werror, which nixpkgs' format hardening breaks.
+    "test/software/test_spiflash.py"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Compile host C with gcc and GNU ld options.
+    "test/software/test_bios_boot.py"
+    "test/software/test_bios_commands.py"
+    "test/software/test_bios_console.py"
+    "test/software/test_bios_network.py"
+    "test/software/test_litedram_accessors.py"
+    "test/software/test_spisdcard.py"
+    "test/software/test_timeout.py"
+  ];
+
+  pythonImportsCheck = [
+    "litex"
+    "litex.soc.integration.builder"
+  ];
+
+  meta = {
+    description = "Framework to build FPGA cores and SoCs";
+    homepage = "https://github.com/enjoy-digital/litex";
+    changelog = "https://github.com/enjoy-digital/litex/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ gonsolo ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b183fdeee765..2fb7a5130906 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10252,6 +10252,8 @@ self: super: with self; {
 
   litestar-htmx = callPackage ../development/python-modules/litestar-htmx { };
 
+  litex = callPackage ../development/python-modules/litex { };
+
   littleutils = callPackage ../development/python-modules/littleutils { };
 
   livekit-api = callPackage ../development/python-modules/livekit-api { };
