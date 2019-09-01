From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nvidia module: set LD_LIBRARY_PATH
Date: Sun, 01 Sep 2019 18:23:18 +0000
Message-ID: <67893.patch.666a1d933ecf@nixpkgs.nixlore.dev>
In-Reply-To: <67893@nixpkgs.nixlore.dev>
References: <67893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67893/commits/666a1d933ecfaaf9b261380115f7be2b479a9a6b
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's needed for CUDA driver, which applications are supposed to dlopen() and
which is a driver version-dependent.
---
 nixos/modules/hardware/video/nvidia.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 3ab2afc97407..f566a4d42026 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -176,6 +176,8 @@ in
 
     hardware.opengl.package = nvidia_x11.out;
     hardware.opengl.package32 = nvidia_libs32;
+    # Needed for libcuda.so, which is CUDA driver.
+    hardware.opengl.setLdLibraryPath = true;
 
     environment.systemPackages = [ nvidia_x11.bin nvidia_x11.settings ]
       ++ lib.filter (p: p != null) [ nvidia_x11.persistenced ];
