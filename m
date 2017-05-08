From: "Bo Bakker" <bobakk3r@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Restrict architectures to x86_64
Date: Mon, 08 May 2017 12:56:22 +0000
Message-ID: <25614.patch.29c8d83f8856@nixpkgs.nixlore.dev>
In-Reply-To: <25614@nixpkgs.nixlore.dev>
References: <25614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25614/commits/29c8d83f885622f813b36471fc43eb894bcda765
X-GitHub-Login: bobakker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/hpx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/hpx/default.nix b/pkgs/development/libraries/hpx/default.nix
index b4f6c32d16f5..452a159bb28c 100644
--- a/pkgs/development/libraries/hpx/default.nix
+++ b/pkgs/development/libraries/hpx/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
     description = "C++ standard library for concurrency and parallelism";
     homepage = "https://github.com/STEllAR-GROUP/hpx";
     license = stdenv.lib.licenses.boost;
-    platforms = stdenv.lib.platforms.linux;
+    platforms = [ "x86_64-linux" ]; # stdenv.lib.platforms.linux;
     maintainers = with stdenv.lib.maintainers; [ bobakker ];
   };
 }
