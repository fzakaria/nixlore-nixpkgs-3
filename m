From: "Bart Brouns" <bart@magnetopon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix 64bit build of jaaa
Date: Tue, 21 Apr 2015 18:57:47 +0000
Message-ID: <7502.patch.b2e382ecb960@nixpkgs.nixlore.dev>
In-Reply-To: <7502@nixpkgs.nixlore.dev>
References: <7502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7502/commits/b2e382ecb9606b9c541b98b4887b1883a9dbfb91
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libclxclient/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libclxclient/default.nix b/pkgs/development/libraries/libclxclient/default.nix
index 0d2f4c84d356..814c30da1121 100644
--- a/pkgs/development/libraries/libclxclient/default.nix
+++ b/pkgs/development/libraries/libclxclient/default.nix
@@ -20,8 +20,7 @@ stdenv.mkDerivation rec {
     sed -e "s@/usr/local@$out@" -i Makefile
     sed -e "s@#include <clthreads.h>@#include <${libclthreads}/include>@" -i clxclient.h
     sed -e "s@ldconfig@@" -i Makefile
-    sed -e "s@lib$(SUFFIX)@lib@" -i Makefile
-
+    sed -e "s@SUFFIX :=.*@SUFFIX =@" -i Makefile
   '';
 
   fixupPhase = ''
