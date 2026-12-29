From: "gothpony" <373143378+ihatemicroslop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.triton-cpu: init at 3.8.0
Date: Tue, 29 Dec 2026 00:07:03 +0000
Message-ID: <608739.patch.e522432d8b2b@nixpkgs.nixlore.dev>
In-Reply-To: <608739@nixpkgs.nixlore.dev>
References: <608739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608739/commits/e522432d8b2bbc0f8451bea02afeb6f704163d64
X-GitHub-Login: ihatemicroslop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229000703.EJ3UKEzz2AWlWOTtcUSiFSbbk9dUFmuN93xe_AiN1Ro@z>

Assisted-by: Opencode / Deepseek v4,1 flash 1214
---
 .../python-modules/triton-cpu/default.nix     | 98 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  3 +-
 2 files changed, 100 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/triton-cpu/default.nix

diff --git a/pkgs/development/python-modules/triton-cpu/default.nix b/pkgs/development/python-modules/triton-cpu/default.nix
new file mode 100644
index 000000000000..cf09e03ebf16
--- /dev/null
+++ b/pkgs/development/python-modules/triton-cpu/default.nix
@@ -0,0 +1,98 @@
+{
+  lib,
+  stdenv,
+  python,
+  buildPythonPackage,
+  setuptools,
+  pybind11,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  nanobind,
+  git,
+  fetchurl,
+  unzip,
+  gnutar,
+  runCommand,
+  libxml2,
+  ncurses,
+  zlib,
+
+}:
+let
+  sleef = fetchFromGitHub {
+    owner = "shibatch";
+    repo = "sleef";
+    rev = "93f04d869471ce4d007abaebb8c6a7bc62749f61";
+    hash = "sha256-jLRXt8BYzfSUSIFUm1Jvw7KGk0k8yQknP2p66oAoUXw=";
+  };
+
+  llvmArchive = fetchurl {
+    url = "https://oaitriton.blob.core.windows.net/public/llvm-builds/llvm-62b7cf96-ubuntu-x64-2.tar.gz";
+    hash = "sha256-XO9KmgpWBO3h9oz+V2Wur6/QtfNJ2GiYXs20dJBY3Ts=";
+  };
+
+  llvm = runCommand "triton-llvm" {
+    nativeBuildInputs = [ gnutar ];
+  } ''
+    mkdir -p "$out"
+    tar --strip-components=1 -xzf "${llvmArchive}" -C "$out"
+    test -d "$out/include"
+    test -d "$out/lib"
+    test -x "$out/bin/FileCheck"
+  '';
+
+  jsonArchive = fetchurl {
+    url = "https://github.com/nlohmann/json/releases/download/v3.11.3/include.zip";
+    hash = "sha256-oiRh0TEZrFx48gXT3x2xNAPljOG7F5TtyTE2dzE/Sp0=";
+  };
+
+  json = runCommand "triton-json" {
+    nativeBuildInputs = [ unzip ];
+  } ''
+    mkdir -p "$out"
+    unzip -q "${jsonArchive}" -d "$out"
+    test -d "$out/include/nlohmann"
+  '';
+in
+buildPythonPackage (finalAttrs: {
+  pname = "triton-cpu";
+  version = "3.8.0";
+  pyproject = true;
+  src = fetchFromGitHub {
+  owner = "triton-lang";
+  repo = "triton-cpu";
+  tag = "v${finalAttrs.version}";
+  hash = "sha256-3u0qi+j2zAJwGiJV6C0Ef7QeWC+RTBvQZSrdsmhQRP4=";
+  };
+
+  
+  build-system = [setuptools nanobind];
+  nativeBuildInputs = [cmake ninja git];
+  buildInputs = [
+    libxml2.dev
+    ncurses
+    zlib
+  ];
+  dontUseCmakeConfigure = true;
+  env = {
+    TRITON_OFFLINE_BUILD = "1";
+    TRITON_BUILD_PROTON = "OFF";
+    LLVM_SYSPATH = "${llvm}";
+    JSON_SYSPATH = "${json}";
+  };
+  preBuild = ''
+    export TRITON_HOME="$TMPDIR"
+  '';
+  postPatch = ''
+    rm -rf third_party/sleef
+    cp -r ${sleef} third_party/sleef
+    chmod -R u+w third_party/sleef
+
+    substituteInPlace pyproject.toml \
+    --replace-fail 'cmake>=3.20,<4.0' 'cmake>=3.20' \
+    --replace-fail 'nanobind==2.10.2' 'nanobind' 
+      '';
+  pythonImportsCheck = [ "triton" ];  
+}
+)
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 16ac5c4399ed..c49d3d7fde8c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21758,7 +21758,8 @@ self: super: with self; {
   triton-bin = callPackage ../development/python-modules/triton/bin.nix { };
 
   triton-cuda = self.triton.override { cudaSupport = true; };
-
+  triton-cpu = callPackage ../development/python-modules/triton-cpu { };
+  
   triton-kernels = callPackage ../development/python-modules/triton-kernels { };
 
   triton-no-cuda = self.triton.override { cudaSupport = false; };
