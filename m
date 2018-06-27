From: "Kevin Liu" <kevin@potatofrom.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] firebird-emu: limit platform to linux
Date: Wed, 27 Jun 2018 18:24:01 +0000
Message-ID: <42663.patch.df0daf5d13bd@nixpkgs.nixlore.dev>
In-Reply-To: <42663@nixpkgs.nixlore.dev>
References: <42663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42663/commits/df0daf5d13bd04c84716d0b8b6c178443abcda61
X-GitHub-Login: kliu128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other platforms fail to compile currently.
---
 pkgs/misc/emulators/firebird-emu/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/misc/emulators/firebird-emu/default.nix b/pkgs/misc/emulators/firebird-emu/default.nix
index 2f89e23e434f..882bf13f4eaf 100644
--- a/pkgs/misc/emulators/firebird-emu/default.nix
+++ b/pkgs/misc/emulators/firebird-emu/default.nix
@@ -32,6 +32,7 @@ stdenv.mkDerivation rec {
     description = "Third-party multi-platform emulator of the ARM-based TI-Nspire™ calculators";
     license = stdenv.lib.licenses.gpl3;
     maintainers = with stdenv.lib.maintainers; [ pneumaticat ];
-    platforms = stdenv.lib.platforms.unix;
+    # Only tested on Linux, but likely possible to build on, e.g. macOS
+    platforms = stdenv.lib.platforms.linux;
   };
 }
