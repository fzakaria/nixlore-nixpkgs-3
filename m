From: "Lukas Lihotzki" <lukas.lihotzki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nvidia: install selected version of 32-bit library
Date: Tue, 03 Feb 2015 18:04:12 +0000
Message-ID: <6120.patch.a2a8aa1796bb@nixpkgs.nixlore.dev>
In-Reply-To: <6120@nixpkgs.nixlore.dev>
References: <6120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6120/commits/a2a8aa1796bb0784bc94274386b1007fdf2e8480
X-GitHub-Login: lukaslihotzki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/nvidia.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 325aa5f093f8..207e5707ceef 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -40,7 +40,16 @@ in
       '';
 
     hardware.opengl.package = nvidia_x11;
-    hardware.opengl.package32 = pkgs_i686.linuxPackages.nvidia_x11.override { libsOnly = true; kernel = null; };
+    hardware.opengl.package32 =
+      if elem "nvidia" drivers then
+        pkgs_i686.linuxPackages.nvidia_x11.override { libsOnly = true; kernel = null; }
+      else if elem "nvidiaLegacy173" drivers then
+        pkgs_i686.linuxPackages.nvidia_x11_legacy173.override { libsOnly = true; kernel = null; }
+      else if elem "nvidiaLegacy304" drivers then
+        pkgs_i686.linuxPackages.nvidia_x11_legacy304.override { libsOnly = true; kernel = null; }
+      else if elem "nvidiaLegacy340" drivers then
+        pkgs_i686.linuxPackages.nvidia_x11_legacy340.override { libsOnly = true; kernel = null; }
+      else throw "impossible";
 
     environment.systemPackages = [ nvidia_x11 ];
 
