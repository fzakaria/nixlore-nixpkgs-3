From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] voxtype: Enable SIMD in the bundled whisper.cpp & add sh to wrapper path
Date: Thu, 24 Dec 2026 17:03:14 +0000
Message-ID: <606978.patch.ec3132212165@nixpkgs.nixlore.dev>
In-Reply-To: <606978@nixpkgs.nixlore.dev>
References: <606978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606978/commits/ec3132212165066d1880a5dabaf24e795c052501
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/voxtype/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/vo/voxtype/package.nix b/pkgs/by-name/vo/voxtype/package.nix
index 1a0a0edc8c75..24b427af9c92 100644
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
@@ -140,6 +141,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
       stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64
     ) "-C target-cpu=x86-64-v3";
   }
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
@@ -171,6 +179,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
           [
             libnotify
             pulseaudio # pactl for media ducking
+            runtimeShellPackage # sh for the post-process and pre/post-output commands
             which
           ]
           ++ lib.optionals vulkanSupport [
