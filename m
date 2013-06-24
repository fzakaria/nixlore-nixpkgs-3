From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] stm32flash: Add meta.platforms
Date: Mon, 24 Jun 2013 11:40:15 +0000
Message-ID: <673.patch.ec62add3ac43@nixpkgs.nixlore.dev>
In-Reply-To: <673@nixpkgs.nixlore.dev>
References: <673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/673/commits/ec62add3ac436e5b9ed57b6480d3a7df14822507
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 pkgs/development/tools/misc/stm32flash/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/misc/stm32flash/default.nix b/pkgs/development/tools/misc/stm32flash/default.nix
index 57ddb253532b..496288285c7b 100644
--- a/pkgs/development/tools/misc/stm32flash/default.nix
+++ b/pkgs/development/tools/misc/stm32flash/default.nix
@@ -20,6 +20,7 @@ stdenv.mkDerivation {
     description = "Open source flash program for the STM32 ARM processors using the ST bootloader.";
     homepage = https://code.google.com/p/stm32flash/;
     license = "GPLv2";
+    platforms = stdenv.lib.platforms.all; # Should work on all platforms
     maintainers = [ stdenv.lib.maintainers.the-kenny ];
   };
 }
