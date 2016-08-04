From: "Michal Rus" <m@michalrus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Enable DRM_GMA600 and DRM_GMA3600 support in gma500_gfx kernel module
Date: Thu, 04 Aug 2016 22:39:49 +0000
Message-ID: <17519.patch.f9d58d66ba84@nixpkgs.nixlore.dev>
In-Reply-To: <17519@nixpkgs.nixlore.dev>
References: <17519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17519/commits/f9d58d66ba8494241584e018d3448b1dfb91f0f5
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #14727
---
 pkgs/os-specific/linux/kernel/common-config.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 37e3859cd059..d68fdf667840 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -165,6 +165,8 @@ with stdenv.lib;
   # Allow specifying custom EDID on the kernel command line
   DRM_LOAD_EDID_FIRMWARE y
   VGA_SWITCHEROO y # Hybrid graphics support
+  DRM_GMA600 y
+  DRM_GMA3600 y
 
   # Sound.
   SND_DYNAMIC_MINORS y
