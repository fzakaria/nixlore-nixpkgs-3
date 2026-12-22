From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gpu-screen-recorder: cleanup, clarify comments
Date: Tue, 22 Dec 2026 23:59:47 +0000
Message-ID: <606212.patch.ba4dce568a11@nixpkgs.nixlore.dev>
In-Reply-To: <606212@nixpkgs.nixlore.dev>
References: <606212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606212/commits/ba4dce568a11644756568c87aefdb36b79515245
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpu-screen-recorder/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gp/gpu-screen-recorder/package.nix b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
index eb1bd9bc91a8..ae84cafb2ff8 100644
--- a/pkgs/by-name/gp/gpu-screen-recorder/package.nix
+++ b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
@@ -77,6 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
   env.NIX_CFLAGS_COMPILE = "-DGSR_FFMPEG_BUNDLED";
 
   mesonBuildType = "release";
+
   mesonFlags = [
     # Install the upstream systemd unit
     (lib.mesonBool "systemd" true)
@@ -84,8 +85,9 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonBool "portal" true)
     # Record audio from single applications
     (lib.mesonBool "app_audio" true)
-    # Handle by the module
+    # Handled by the module
     (lib.mesonBool "capabilities" false)
+    # Handled by hardware.nvidia.powerManagement.enable
     (lib.mesonBool "nvidia_suspend_fix" false)
     # Disable upstream static ffmpeg build
     (lib.mesonBool "ffmpeg_static" false)
