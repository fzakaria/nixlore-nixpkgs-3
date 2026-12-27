From: "Anton Kesy" <anton@kesy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ffmpeg-quality-metrics: init at 3.15.4
Date: Sun, 27 Dec 2026 17:00:11 +0000
Message-ID: <608130.patch.198e8e0e977a@nixpkgs.nixlore.dev>
In-Reply-To: <608130@nixpkgs.nixlore.dev>
References: <608130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608130/commits/198e8e0e977a14fd68b6f808e6d416fff32c4817
X-GitHub-Login: antonkesy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Calculate SSIM, PSNR, VMAF and VIF with FFmpeg.

Wrapped with ffmpeg-full, the ffmpeg variant built with libvmaf.
Upstream ships VMAF models under BSD-2-Clause-Patent; their LICENSE file
is installed alongside them.
---
 .../ff/ffmpeg-quality-metrics/package.nix     | 62 +++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/ff/ffmpeg-quality-metrics/package.nix

diff --git a/pkgs/by-name/ff/ffmpeg-quality-metrics/package.nix b/pkgs/by-name/ff/ffmpeg-quality-metrics/package.nix
new file mode 100644
index 000000000000..3276161cfd7c
--- /dev/null
+++ b/pkgs/by-name/ff/ffmpeg-quality-metrics/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  ffmpeg-full,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "ffmpeg-quality-metrics";
+  version = "3.15.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "slhck";
+    repo = "ffmpeg-quality-metrics";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yjLtL9VpNsEqbYUDk5+FmfyrJebAZMScj51iAY7d/QA=";
+  };
+
+  build-system = with python3Packages; [ uv-build ];
+
+  dependencies = with python3Packages; [
+    ffmpeg-progress-yield
+    tqdm
+  ];
+
+  # VMAF needs an ffmpeg built with libvmaf
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ ffmpeg-full ])
+  ];
+
+  nativeCheckInputs = [
+    ffmpeg-full
+    python3Packages.pytestCheckHook
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  pythonImportsCheck = [ "ffmpeg_quality_metrics" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Calculate video quality metrics with FFmpeg (SSIM, PSNR, VMAF, VIF)";
+    homepage = "https://github.com/slhck/ffmpeg-quality-metrics";
+    changelog = "https://github.com/slhck/ffmpeg-quality-metrics/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = with lib.licenses; [
+      mit
+      # bundled VMAF models
+      bsd2Patent
+    ];
+    mainProgram = "ffmpeg-quality-metrics";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ antonkesy ];
+  };
+})
