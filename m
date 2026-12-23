From: "assembledev" <299203145+assembledev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] transcribe-cpp: init at 0.6.0
Date: Wed, 23 Dec 2026 08:39:41 +0000
Message-ID: <606318.patch.63f740dc05ed@nixpkgs.nixlore.dev>
In-Reply-To: <606318@nixpkgs.nixlore.dev>
References: <606318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606318/commits/63f740dc05ed49f18ce2d9347bd4d4506930a44a
X-GitHub-Login: assembledev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/transcribe-cpp/package.nix | 61 ++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/tr/transcribe-cpp/package.nix

diff --git a/pkgs/by-name/tr/transcribe-cpp/package.nix b/pkgs/by-name/tr/transcribe-cpp/package.nix
new file mode 100644
index 000000000000..f7b078b36f8e
--- /dev/null
+++ b/pkgs/by-name/tr/transcribe-cpp/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  shaderc,
+  spirv-headers,
+  vulkan-headers,
+  vulkan-loader,
+  vulkanSupport ? stdenv.hostPlatform.isLinux,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "transcribe-cpp";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "handy-computer";
+    repo = "transcribe.cpp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ExSBAUURQoSt5wpiyPzTqJWJgsoa3u36v8/FHhbw3nY=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ]
+  ++ lib.optional vulkanSupport shaderc;
+
+  buildInputs = lib.optionals vulkanSupport [
+    spirv-headers
+    vulkan-headers
+    vulkan-loader
+  ];
+
+  # Upstream builds the CLI as an example but only installs the library.
+  postPatch = ''
+    echo 'install(TARGETS transcribe-cli)' >> examples/cli/CMakeLists.txt
+  '';
+
+  cmakeFlags = [
+    (lib.cmakeBool "TRANSCRIBE_X86_CONSERVATIVE" true)
+    (lib.cmakeBool "TRANSCRIBE_BUILD_SHARED" true)
+    (lib.cmakeBool "TRANSCRIBE_VULKAN" vulkanSupport)
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Offline speech recognition library and command-line tool based on ggml";
+    homepage = "https://github.com/handy-computer/transcribe.cpp";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.assembledev ];
+    mainProgram = "transcribe-cli";
+    platforms = lib.platforms.linux;
+  };
+})
