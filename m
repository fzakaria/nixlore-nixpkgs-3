From: "Yardanico" <21169548+Yardanico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Mark nvidia driver as broken on 4.18
Date: Thu, 23 Aug 2018 18:04:03 +0000
Message-ID: <45509.patch.c2e583fc7593@nixpkgs.nixlore.dev>
In-Reply-To: <45509@nixpkgs.nixlore.dev>
References: <45509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45509/commits/c2e583fc7593219e1d19c3c15a3365f36e4b1eab
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addition to https://github.com/NixOS/nixpkgs/pull/45410
---
 pkgs/os-specific/linux/nvidia-x11/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
index 0ededc08050d..eeb5a3588e3f 100644
--- a/pkgs/os-specific/linux/nvidia-x11/generic.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/generic.nix
@@ -84,6 +84,7 @@ let
       platforms = [ "i686-linux" "x86_64-linux" ];
       maintainers = [ maintainers.vcunat ];
       priority = 4; # resolves collision with xorg-server's "lib/xorg/modules/extensions/libglx.so"
+      broken = stdenv.lib.versionAtLeast kernel.version "4.18";
     };
   };
 
