From: "felix" <in@0x23.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] beanstalkd: fix build on darwin
Date: Sat, 26 Dec 2026 20:32:02 +0000
Message-ID: <607759.patch.9c83a305cd9f@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/9c83a305cd9f6ea07d45375496f894f752f8af2e
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/be/beanstalkd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/be/beanstalkd/package.nix b/pkgs/by-name/be/beanstalkd/package.nix
index 45228640a9ee..eb81c7ef506e 100644
--- a/pkgs/by-name/be/beanstalkd/package.nix
+++ b/pkgs/by-name/be/beanstalkd/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
   hardeningDisable = [ "fortify" ];
 
   # fix build w/ glibc-2.44
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers";
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-Wno-error=discarded-qualifiers";
 
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
