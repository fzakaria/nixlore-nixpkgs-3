From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/32] cudaPackages_13_5.rapids-cmake: 26.08.00 -> 26.10.00
Date: Mon, 28 Dec 2026 03:58:32 +0000
Message-ID: <608339.patch.4acb77b834a0@nixpkgs.nixlore.dev>
In-Reply-To: <608339@nixpkgs.nixlore.dev>
References: <608339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608339/commits/4acb77b834a047ba87e792bb21f35199f0eaf638
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228035832.xn8PAoRnP12Qm_oyZfTM0MUSZ75Aq5_1qj1chsf1cAg@z>

Assisted-by: Freehand (OpenAI gpt-6.3-astra)
---
 .../cuda-modules/packages/rapids-cmake.nix    | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)
 create mode 100644 pkgs/development/cuda-modules/packages/rapids-cmake.nix

diff --git a/pkgs/development/cuda-modules/packages/rapids-cmake.nix b/pkgs/development/cuda-modules/packages/rapids-cmake.nix
new file mode 100644
index 000000000000..d1b5ed25eddf
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/rapids-cmake.nix
@@ -0,0 +1,20 @@
+{
+  pkgs,
+  fetchFromGitHub,
+  rapids-logger,
+  cudaMajorMinorVersion,
+}:
+if cudaMajorMinorVersion != "13.5" then
+  pkgs.rapids-cmake
+else
+  (pkgs.rapids-cmake.override { inherit rapids-logger; }).overrideAttrs (
+    finalAttrs: _: {
+      version = "26.10.00";
+      src = fetchFromGitHub {
+        owner = "rapidsai";
+        repo = "rapids-cmake";
+        tag = "v${finalAttrs.version}";
+        hash = "sha256-6w90XfVJPL05pMyVV2AaCi9PRkECfMDz3qM3Lfb3pc0=";
+      };
+    }
+  )
