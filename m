From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] voxtype: Enable SIMD in the bundled whisper.cpp & add sh to wrapper path
Date: Thu, 24 Dec 2026 17:03:14 +0000
Message-ID: <606978.patch.fd4a4513310e@nixpkgs.nixlore.dev>
In-Reply-To: <606978@nixpkgs.nixlore.dev>
References: <606978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606978/commits/fd4a4513310eb5d0d84c85ef85cf4cb55c594685
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/voxtype/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/vo/voxtype/package.nix b/pkgs/by-name/vo/voxtype/package.nix
index 1a0a0edc8c75..2f6582c1d479 100644
--- a/pkgs/by-name/vo/voxtype/package.nix
+++ b/pkgs/by-name/vo/voxtype/package.nix
@@ -20,6 +20,7 @@
   openssl,
   pciutils,
   pulseaudio,
+  runtimeShellPackage,
   sqlite,
   wl-clipboard,
   wtype,
@@ -140,6 +141,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
       stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64
     ) "-C target-cpu=x86-64-v3";
   }
+  # ggml disables x86 SIMD when SOURCE_DATE_EPOCH is set, therefore we
+  # explicitly pass these flags. whisper-rs-sys passes GGML_* flags to cmake
+  // lib.optionalAttrs (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) {
+    GGML_AVX = "ON";
+    GGML_AVX2 = "ON";
+    GGML_BMI2 = "ON";
+    GGML_F16C = "ON";
+    GGML_FMA = "ON";
+  }
   // lib.optionalAttrs hipSupport {
     HIP_PATH = "${rocmPackages.clr}";
     AMDGPU_TARGETS = rocmGpuTargets;
@@ -171,6 +181,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
           [
             libnotify
             pulseaudio # pactl for media ducking
+            runtimeShellPackage # sh for the post-process and pre/post-output commands
             which
           ]
           ++ lib.optionals vulkanSupport [
