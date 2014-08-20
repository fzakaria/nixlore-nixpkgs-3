From: "Cray Elliott" <MP2E@archlinux.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Install libnvidia-glsi, this fixes firefox and chromium for nvidia-x11 users
Date: Wed, 20 Aug 2014 21:21:25 +0000
Message-ID: <3699.patch.5cd3ddebe061@nixpkgs.nixlore.dev>
In-Reply-To: <3699@nixpkgs.nixlore.dev>
References: <3699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3699/commits/5cd3ddebe06114dcafd8341938366c94ba8d9f1e
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

broken because of the interaction of 2015aecd44919666377af1f15a36b402624e7f76
with 477eb18d18843d91c2004f72d5377c7a5edac941
---
 pkgs/os-specific/linux/nvidia-x11/builder.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh
index 6acab2424c8d..fa3681576e26 100755
--- a/pkgs/os-specific/linux/nvidia-x11/builder.sh
+++ b/pkgs/os-specific/linux/nvidia-x11/builder.sh
@@ -34,7 +34,7 @@ installPhase() {
     mkdir -p $out/lib/vendors
 
     for f in \
-      libcuda libGL libnvcuvid libnvidia-cfg libnvidia-compiler \
+      libcuda libGL libnvcuvid libnvidia-cfg libnvidia-compiler libnvidia-glsi \
       libnvidia-encode libnvidia-glcore libnvidia-ml libnvidia-opencl \
       libnvidia-tls libOpenCL libnvidia-tls libvdpau_nvidia libEGL libGLESv2
     do
