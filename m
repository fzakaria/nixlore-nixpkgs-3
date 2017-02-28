From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] herwig: disable i686-linux
Date: Tue, 28 Feb 2017 16:56:51 +0000
Message-ID: <23284.patch.e24dde9a4434@nixpkgs.nixlore.dev>
In-Reply-To: <23284@nixpkgs.nixlore.dev>
References: <23284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23284/commits/e24dde9a443416ddcf7fb7a028b4e1609896b153
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/physics/herwig/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/physics/herwig/default.nix b/pkgs/development/libraries/physics/herwig/default.nix
index cb765f761d78..5fe8945bcac4 100644
--- a/pkgs/development/libraries/physics/herwig/default.nix
+++ b/pkgs/development/libraries/physics/herwig/default.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     description = "A multi-purpose particle physics event generator";
     license     = stdenv.lib.licenses.gpl2;
     homepage    = https://herwig.hepforge.org/;
-    platforms   = stdenv.lib.platforms.unix;
+    platforms   = [ "x86_64-darwin" "x86_64-linux" ];
     maintainers = with stdenv.lib.maintainers; [ veprbl ];
   };
 }
