From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/33] cudaPackages_13_5.rapids-logger: 0.2.3 -> 0.3.0
Date: Mon, 28 Dec 2026 03:58:33 +0000
Message-ID: <608339.patch.c972d042bccb@nixpkgs.nixlore.dev>
In-Reply-To: <608339@nixpkgs.nixlore.dev>
References: <608339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608339/commits/c972d042bccbb6dc57bc7551d344da5df39f5301
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228035833.3yDhxMVE-EMEGfxDecihUejYS1pLbKy2b1sYtskFFCs@z>

Assisted-by: Freehand (OpenAI gpt-6.3-astra)
---
 .../cuda-modules/packages/rapids-logger.nix   | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)
 create mode 100644 pkgs/development/cuda-modules/packages/rapids-logger.nix

diff --git a/pkgs/development/cuda-modules/packages/rapids-logger.nix b/pkgs/development/cuda-modules/packages/rapids-logger.nix
new file mode 100644
index 000000000000..d169f5499510
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/rapids-logger.nix
@@ -0,0 +1,20 @@
+{
+  pkgs,
+  fetchFromGitHub,
+  rapids-cmake,
+  cudaMajorMinorVersion,
+}:
+if cudaMajorMinorVersion != "13.5" then
+  pkgs.rapids-logger
+else
+  (pkgs.rapids-logger.override { inherit rapids-cmake; }).overrideAttrs (
+    finalAttrs: _: {
+      version = "0.3.0";
+      src = fetchFromGitHub {
+        owner = "rapidsai";
+        repo = "rapids-logger";
+        tag = "v${finalAttrs.version}";
+        hash = "sha256-YRGq5KtVvpi8liLMjrYSsG1PvBxUDD394Kz7LTaLWH0=";
+      };
+    }
+  )
