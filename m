From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] libretro.parallel-n64: fix build on darwin
Date: Mon, 28 Dec 2026 02:52:59 +0000
Message-ID: <608313.patch.54d0205a10a2@nixpkgs.nixlore.dev>
In-Reply-To: <608313@nixpkgs.nixlore.dev>
References: <608313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608313/commits/54d0205a10a28e719f7679e6dedfbbfe6e259975
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/li/libretroPackages/cores/parallel-n64.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/parallel-n64.nix b/pkgs/by-name/li/libretroPackages/cores/parallel-n64.nix
index 2a6bc7f674d1..208943a8c70f 100644
--- a/pkgs/by-name/li/libretroPackages/cores/parallel-n64.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/parallel-n64.nix
@@ -7,6 +7,7 @@
   libpng,
   mkLibretroCore,
   nasm,
+  perl,
 }:
 mkLibretroCore {
   core = "parallel-n64";
@@ -19,7 +20,9 @@ mkLibretroCore {
     hash = "sha256-B8WGM36PkEVww2gbUjd8Yuor5B7s7o4n6oOzSgUQrvA=";
   };
 
-  extraNativeBuildInputs = lib.optionals stdenv.hostPlatform.isx86 [ nasm ];
+  extraNativeBuildInputs =
+    lib.optionals stdenv.hostPlatform.isx86 [ nasm ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ perl ];
 
   extraBuildInputs = [
     libGLU
@@ -32,7 +35,7 @@ mkLibretroCore {
     "HAVE_PARALLEL_RSP=1"
     "ARCH=${stdenv.hostPlatform.parsed.cpu.name}"
   ];
-  postPatch = lib.optionalString stdenv.hostPlatform.isAarch64 ''
+  postPatch = lib.optionalString (stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux) ''
     sed -i -e '1 i\CPUFLAGS += -DARM_FIX -DNO_ASM -DARM_ASM -DDONT_WANT_ARM_OPTIMIZATIONS -DARM64' Makefile \
     && sed -i -e 's,CPUFLAGS  :=,,g' Makefile
   '';
