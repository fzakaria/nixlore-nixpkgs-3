From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] x16: fix build on darwin, unmark broken on aarch64
Date: Fri, 01 Jan 2027 12:11:44 +0000
Message-ID: <610126.patch.fdb807aaf1a3@nixpkgs.nixlore.dev>
In-Reply-To: <610126@nixpkgs.nixlore.dev>
References: <610126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610126/commits/fdb807aaf1a3b8d15b26f0a186f3dd8ef5deeb0f
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101121144.WAdo302aXzUFf7KHuQnQtUgebFs_veP3GIr_nGA2cVA@z>

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/x1/x16/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/x1/x16/package.nix b/pkgs/by-name/x1/x16/package.nix
index ce220b559bd4..40fbf352ecb7 100644
--- a/pkgs/by-name/x1/x16/package.nix
+++ b/pkgs/by-name/x1/x16/package.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   # fix build w/ glibc-2.44
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers";
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-Wno-error=discarded-qualifiers";
 
   postPatch = ''
     substituteInPlace Makefile \
@@ -65,6 +65,5 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ pluiedev ];
     mainProgram = "x16emu";
     inherit (SDL2.meta) platforms;
-    broken = stdenv.hostPlatform.isAarch64; # ofborg fails to compile it
   };
 })
