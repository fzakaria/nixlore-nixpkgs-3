From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux-headers: Remove dead old version
Date: Thu, 14 Sep 2017 23:29:59 +0000
Message-ID: <29403.patch.fb5d7b218d94@nixpkgs.nixlore.dev>
In-Reply-To: <29403@nixpkgs.nixlore.dev>
References: <29403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29403/commits/fb5d7b218d940e99e5cf86c5940175ea02dcc065
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sat around unused for who knows how long
---
 .../linux/kernel-headers/default.nix          | 29 -------------------
 1 file changed, 29 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/kernel-headers/default.nix

diff --git a/pkgs/os-specific/linux/kernel-headers/default.nix b/pkgs/os-specific/linux/kernel-headers/default.nix
deleted file mode 100644
index da67747b8b24..000000000000
--- a/pkgs/os-specific/linux/kernel-headers/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ stdenv, kernel, perl
-, hostPlatform
-}:
-
-let
-  baseBuildFlags = [ "INSTALL_HDR_PATH=$(out)" "headers_install" ];
-in stdenv.mkDerivation {
-  name = "linux-headers-${kernel.version}";
-
-  inherit (kernel) src patches;
-
-  nativeBuildInputs = [ perl ];
-
-  buildFlags = [ "ARCH=${stdenv.platform.kernelArch}" ] ++ baseBuildFlags;
-
-  crossAttrs = {
-    inherit (kernel.crossDrv) src patches;
-    buildFlags = [ "ARCH=${hostPlatform.platform.kernelArch}" ] ++ baseBuildFlags;
-  };
-
-  installPhase = ''
-    find $out \( -name ..install.cmd -o -name .install \) -print0 | xargs -0 rm
-  '';
-
-  # Headers shouldn't reference anything else
-  allowedReferences = [];
-
-  meta.platforms = stdenv.lib.platforms.linux;
-}
