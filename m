From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/67] rocmPackages_10.hipfile: init
Date: Mon, 07 Dec 2026 13:05:29 +0000
Message-ID: <598757.patch.95b902d5d970@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/95b902d5d970a005d4575b30144b9637910a169e
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130529.P-HHFGL1FeKx_iE_y6WsuhEHaOQX8tleepYv9k4q-60@z>

---
 pkgs/development/rocm-modules/10/default.nix  |  2 +
 .../rocm-modules/10/hipfile/default.nix       | 54 +++++++++++++++++++
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/rocm-modules/10/hipfile/default.nix

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 8282795a9cba..27c107909372 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -126,6 +126,8 @@ let
 
       rocshmem = self.callPackage ./rocshmem { };
 
+      hipfile = self.callPackage ./hipfile { };
+
       hipcub = self.callPackage ./hipcub { };
 
       #hipsparse = self.callPackage ./hipsparse { };
diff --git a/pkgs/development/rocm-modules/10/hipfile/default.nix b/pkgs/development/rocm-modules/10/hipfile/default.nix
new file mode 100644
index 000000000000..e238759a181e
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/hipfile/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rocmUpdateScript,
+  cmake,
+  rocm-cmake,
+  clr,
+  rocprofiler-register,
+  util-linuxMinimal,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hipfile";
+  version = "10.0";
+
+  src = fetchFromGitHub {
+    owner = "ROCm";
+    repo = "rocm-systems";
+    tag = "therock-${finalAttrs.version}";
+    sparseCheckout = [
+      "projects/hipfile"
+      "shared"
+    ];
+    hash = "sha256-QyBNUECreflWBYTv0SejNIE4ID8FAk4V1c7a5oz+Io4=";
+  };
+  sourceRoot = "${finalAttrs.src.name}/projects/hipfile";
+
+  nativeBuildInputs = [
+    cmake
+    rocm-cmake
+    clr
+  ];
+
+  buildInputs = [
+    util-linuxMinimal
+    rocprofiler-register
+  ];
+
+  env.CXXFLAGS = "-I${util-linuxMinimal.dev}/include";
+  cmakeFlags = [
+    (lib.cmakeFeature "ROCM_PATH" "${clr}")
+  ];
+
+  passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
+
+  meta = {
+    description = "hipFile is AMD's Infinity Storage library that provides direct-to-GPU I/O for the ROCm platform";
+    homepage = "https://github.com/ROCm/rocm-systems/tree/develop/projects/hipfile";
+    license = lib.licenses.mit;
+    teams = [ lib.teams.rocm ];
+    platforms = lib.platforms.linux;
+  };
+})
