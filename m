From: "Andreas Wendleder" <andreas.wendleder@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] prjxray: init at 0.9.2
Date: Fri, 20 Nov 2026 00:56:25 +0000
Message-ID: <590687.patch.9e190008fa82@nixpkgs.nixlore.dev>
In-Reply-To: <590687@nixpkgs.nixlore.dev>
References: <590687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590687/commits/9e190008fa82ccc913d5c44bdb5cca3ed408cc69
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 7-series bitstream tools (fasm2frames, xc7frames2bit, bit2fasm) that
complete the yosys + nextpnr-xilinx flow; the openXC7 fork, matching the
database nextpnr-xilinx bundles.

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_015ELuVQnxYfvRGHKgZVYXSZ
---
 pkgs/by-name/pr/prjxray/package.nix | 61 +++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/pr/prjxray/package.nix

diff --git a/pkgs/by-name/pr/prjxray/package.nix b/pkgs/by-name/pr/prjxray/package.nix
new file mode 100644
index 000000000000..3a1d743dd2d0
--- /dev/null
+++ b/pkgs/by-name/pr/prjxray/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  python3Packages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "prjxray";
+  version = "0.9.2";
+
+  # The openXC7 fork, which nextpnr-xilinx's database comes from.
+  src = fetchFromGitHub {
+    owner = "openXC7";
+    repo = "prjxray";
+    tag = finalAttrs.version;
+    fetchSubmodules = true;
+    hash = "sha256-KrPYNm8ooh49WGiJOqZD1dYgptUYNRP/jKU9C4gvgiw=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    python3Packages.wrapPython
+  ];
+
+  cmakeFlags = [ (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5") ];
+
+  pythonPath = with python3Packages; [
+    fasm
+    intervaltree
+    numpy
+    pyjson5
+    pyyaml
+    simplejson
+  ];
+
+  # The Python library and the FASM-to-frames and bitstream-to-FASM converters.
+  postInstall = ''
+    mkdir -p $out/${python3Packages.python.sitePackages}
+    cp -r ../prjxray $out/${python3Packages.python.sitePackages}/
+    install -Dm755 ../utils/fasm2frames.py $out/bin/fasm2frames
+    install -Dm755 ../utils/bit2fasm.py $out/bin/bit2fasm
+  '';
+
+  postFixup = ''
+    wrapPythonPrograms
+  '';
+
+  meta = {
+    description = "Documentation and tools for the Xilinx 7-series FPGA bitstream format";
+    homepage = "https://github.com/openXC7/prjxray";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ gonsolo ];
+    platforms = lib.platforms.linux;
+    mainProgram = "xc7frames2bit";
+  };
+})
