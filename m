From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libjpeg_turbo: Fix tests with musl.
Date: Thu, 16 May 2019 01:55:19 +0000
Message-ID: <61579.patch.b2f53bfd39d8@nixpkgs.nixlore.dev>
In-Reply-To: <61579@nixpkgs.nixlore.dev>
References: <61579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61579/commits/b2f53bfd39d80e4106195ada4ad77f933fb3e521
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The path given in LD_LIBRARY_PATH was wrong; the .so files were in
a `build` subdir of what was set.

For glibc that doesn't seem to matter at all, but with `pkgsMusl`
the tests complained about the lack of `.so` file and many tests failed.
---
 pkgs/development/libraries/libjpeg-turbo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libjpeg-turbo/default.nix b/pkgs/development/libraries/libjpeg-turbo/default.nix
index ebcf51dfd030..e38160e39e5e 100644
--- a/pkgs/development/libraries/libjpeg-turbo/default.nix
+++ b/pkgs/development/libraries/libjpeg-turbo/default.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
   doCheck = true; # not cross;
   checkTarget = "test";
   preCheck = ''
-    export LD_LIBRARY_PATH="$NIX_BUILD_TOP/${name}:$LD_LIBRARY_PATH"
+    export LD_LIBRARY_PATH="$NIX_BUILD_TOP/${name}/build:$LD_LIBRARY_PATH"
   '';
 
   meta = with stdenv.lib; {
