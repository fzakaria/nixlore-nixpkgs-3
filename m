From: "Ashley Gillman" <ashley.gillman@my.jcu.edu.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ITK build on darwin
Date: Wed, 15 Mar 2017 13:13:32 +0000
Message-ID: <23918.patch.e7dca2c23093@nixpkgs.nixlore.dev>
In-Reply-To: <23918@nixpkgs.nixlore.dev>
References: <23918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23918/commits/e7dca2c2309389699d510f7df4183331d827ea4c
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/itk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/itk/default.nix b/pkgs/development/libraries/itk/default.nix
index ae1f9996b78a..fab14e5d8b3c 100644
--- a/pkgs/development/libraries/itk/default.nix
+++ b/pkgs/development/libraries/itk/default.nix
@@ -24,6 +24,6 @@ stdenv.mkDerivation rec {
     homepage = http://www.itk.org/;
     license = stdenv.lib.licenses.asl20;
     maintainers = with stdenv.lib.maintainers; [viric];
-    platforms = with stdenv.lib.platforms; linux;
+    platforms = with stdenv.lib.platforms; linux ++ darwin;
   };
 }
