From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hplip: fix evaluation errors on unsupported platforms
Date: Fri, 04 Dec 2015 17:00:03 +0000
Message-ID: <11460.patch.1d1ea29ecc41@nixpkgs.nixlore.dev>
In-Reply-To: <11460@nixpkgs.nixlore.dev>
References: <11460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11460/commits/1d1ea29ecc4147478e01f348c515cb66eaef2b2c
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Evidently, `abort` is unrecoverable, and `throw` should be used instead.
Only partially tested, as I don't have enough RAM right now for it.
---
 pkgs/misc/drivers/hplip/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/drivers/hplip/default.nix b/pkgs/misc/drivers/hplip/default.nix
index 35d32f863ff5..04ebb7a55ee9 100644
--- a/pkgs/misc/drivers/hplip/default.nix
+++ b/pkgs/misc/drivers/hplip/default.nix
@@ -38,14 +38,14 @@ let
     };
 
   hplipArch = hplipPlatforms."${stdenv.system}"
-    or (abort "HPLIP not supported on ${stdenv.system}");
+    or (throw "HPLIP not supported on ${stdenv.system}");
 
   pluginArches = [ "x86_32" "x86_64" ];
 
 in
 
 assert withPlugin -> builtins.elem hplipArch pluginArches
-  || abort "HPLIP plugin not supported on ${stdenv.system}";
+  || throw "HPLIP plugin not supported on ${stdenv.system}";
 
 stdenv.mkDerivation {
   inherit name src;
