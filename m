From: "Cody Opel" <codyopel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nvidia_x11: remove libwfb symlink
Date: Wed, 16 Mar 2016 02:51:16 +0000
Message-ID: <13950.patch.f3d17887baf9@nixpkgs.nixlore.dev>
In-Reply-To: <13950@nixpkgs.nixlore.dev>
References: <13950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13950/commits/f3d17887baf9957c92f8f2bd575d33669020ed83
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nvidia-x11/builder-generic.sh | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/builder-generic.sh b/pkgs/os-specific/linux/nvidia-x11/builder-generic.sh
index f94dc8896aa4..0fc31a70fc88 100644
--- a/pkgs/os-specific/linux/nvidia-x11/builder-generic.sh
+++ b/pkgs/os-specific/linux/nvidia-x11/builder-generic.sh
@@ -370,10 +370,7 @@ installPhase() {
     # Wrapped software rendering library
     if test -z "${libsOnly}" ; then
       nvidia_lib_install 0 0 'libnvidia-wfb' '-' "${version}" 'xorg/modules'
-      # symlink libwfb -> libnvidia-wfb
-      ln -fsv \
-        "${out}/lib/xorg/modules/libnvidia-wfb.so.${version}" \
-        "${out}/lib/xorg/modules/libwfb.so"
+      # TODO: figure out symlink libwfb -> libnvidia-wfb
     fi
 
     # Framebuffer capture library
