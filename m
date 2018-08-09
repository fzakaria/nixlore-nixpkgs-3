From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "Merge #45509: nvidia_x11*: mark broken on 4.18"
Date: Thu, 09 Aug 2018 16:24:36 +0000
Message-ID: <44822.patch.77d49ae9a322@nixpkgs.nixlore.dev>
In-Reply-To: <44822@nixpkgs.nixlore.dev>
References: <44822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44822/commits/77d49ae9a322e18683f5b6cbfc7b18c681eed8e8
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit d5e2f91ec8411b3ca981698d53b12982c93533c5, reversing
changes made to a850a140fbe57e68041806b5a36cb1319e96f21e.
---
 pkgs/os-specific/linux/nvidia-x11/generic.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
index eeb5a3588e3f..0ededc08050d 100644
--- a/pkgs/os-specific/linux/nvidia-x11/generic.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/generic.nix
@@ -84,7 +84,6 @@ let
       platforms = [ "i686-linux" "x86_64-linux" ];
       maintainers = [ maintainers.vcunat ];
       priority = 4; # resolves collision with xorg-server's "lib/xorg/modules/extensions/libglx.so"
-      broken = stdenv.lib.versionAtLeast kernel.version "4.18";
     };
   };
 
