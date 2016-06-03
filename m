From: "Andrey Trachenko" <goodrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] avrgcclibc: enable on Darwin
Date: Fri, 03 Jun 2016 17:50:40 +0000
Message-ID: <15961.patch.20404eac126f@nixpkgs.nixlore.dev>
In-Reply-To: <15961@nixpkgs.nixlore.dev>
References: <15961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15961/commits/20404eac126f843335cec63b2c0913cb288294a1
X-GitHub-Login: goodrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/avr-gcc-with-avr-libc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/misc/avr-gcc-with-avr-libc/default.nix b/pkgs/development/misc/avr-gcc-with-avr-libc/default.nix
index 87a0d0dda9b7..46b0ef722cf8 100644
--- a/pkgs/development/misc/avr-gcc-with-avr-libc/default.nix
+++ b/pkgs/development/misc/avr-gcc-with-avr-libc/default.nix
@@ -70,6 +70,6 @@ stdenv.mkDerivation {
     # I've tried compiling the packages separately.. too much hassle. This just works. Fine.
     license =  ["GPL" "LGPL"]; # see single packages ..
     homepage = []; # dito
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
   };
 }
