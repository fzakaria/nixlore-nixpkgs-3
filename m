From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meson: switch from debug build type to plain.
Date: Wed, 17 Jul 2019 21:16:55 +0000
Message-ID: <65004.patch.4b8dd404ca07@nixpkgs.nixlore.dev>
In-Reply-To: <65004@nixpkgs.nixlore.dev>
References: <65004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65004/commits/4b8dd404ca07fd63bd9aa61a52a991251c5205fa
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This produces optimized binaries with assertion disabled.
To quote the documentation:

> No extra build flags are used, even for compiler warnings, useful for distro
> packagers and other cases where you need to specify all arguments by yourself
---
 pkgs/development/tools/build-managers/meson/setup-hook.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/build-managers/meson/setup-hook.sh b/pkgs/development/tools/build-managers/meson/setup-hook.sh
index 6e8d94523e14..b725b497ad33 100644
--- a/pkgs/development/tools/build-managers/meson/setup-hook.sh
+++ b/pkgs/development/tools/build-managers/meson/setup-hook.sh
@@ -12,6 +12,7 @@ mesonConfigurePhase() {
 
     # See multiple-outputs.sh and meson’s coredata.py
     mesonFlags="\
+        --buildtype plain \
         --libdir=${!outputLib}/lib --libexecdir=${!outputLib}/libexec \
         --bindir=${!outputBin}/bin --sbindir=${!outputBin}/sbin \
         --includedir=${!outputInclude}/include \
