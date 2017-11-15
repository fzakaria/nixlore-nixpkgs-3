From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] linuxPackages_latest.spl: fix evaluation
Date: Wed, 15 Nov 2017 20:48:05 +0000
Message-ID: <31713.patch.7f7aa08332e3@nixpkgs.nixlore.dev>
In-Reply-To: <31713@nixpkgs.nixlore.dev>
References: <31713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31713/commits/7f7aa08332e38a879c649d57662ee4b0b07e232f
X-GitHub-Login: maiksensi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/spl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/spl/default.nix b/pkgs/os-specific/linux/spl/default.nix
index c29328687ac7..1c0705f0e2fc 100644
--- a/pkgs/os-specific/linux/spl/default.nix
+++ b/pkgs/os-specific/linux/spl/default.nix
@@ -52,7 +52,7 @@ let
           kernel.
         '';
 
-        broken = stdenv.lib.versionAtLeast kernel.version "4.14";
+        broken = kernel != null && stdenv.lib.versionAtLeast kernel.version "4.14";
 
         homepage = http://zfsonlinux.org/;
         platforms = platforms.linux;
