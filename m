From: =?utf-8?q?Michal_Min=C3=A1=C5=99?= <mic.liamg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] switched from the current system to the booted one
Date: Sun, 22 Mar 2020 11:04:04 +0000
Message-ID: <83128.patch.22327eab2dac@nixpkgs.nixlore.dev>
In-Reply-To: <83128@nixpkgs.nixlore.dev>
References: <83128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83128/commits/22327eab2dacfdb36a074b3266b33bbb795447b9
X-GitHub-Login: michojel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Michal Minář <mic.liamg@gmail.com>
---
 pkgs/os-specific/linux/ffado/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/ffado/default.nix b/pkgs/os-specific/linux/ffado/default.nix
index 0fc61d0e045f..15f3441e08aa 100644
--- a/pkgs/os-specific/linux/ffado/default.nix
+++ b/pkgs/os-specific/linux/ffado/default.nix
@@ -33,8 +33,7 @@ mkDerivation rec {
 
   prePatch = ''
     substituteInPlace ./support/tools/ffado-diag.in \
-      --replace /lib/modules/ "${kernel.dev}/lib/modules/" \
-      --replace 'stdout ("uname", "-r").rstrip ()' '"${kernel.modDirVersion}"'
+      --replace /lib/modules/ "/run/booted-system/kernel-modules/lib/modules/"
   '';
 
   patches = [
