From: "Ding Xiang Fei" <dingxiangfei2009@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] pass NIX_CFLAGS_COMPILE through mkDerivation instead
Date: Wed, 25 Jul 2018 08:46:27 +0000
Message-ID: <44083.patch.003055a67047@nixpkgs.nixlore.dev>
In-Reply-To: <44083@nixpkgs.nixlore.dev>
References: <44083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44083/commits/003055a670470f678e376be7f9b9051fb242ec0f
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
index fafb5bfeb92c..f4aabb971a6d 100644
--- a/pkgs/servers/sql/postgresql/default.nix
+++ b/pkgs/servers/sql/postgresql/default.nix
@@ -22,9 +22,8 @@ let
 
     makeFlags = [ "world" ];
 
-    preConfigure = ''
-    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I${libxml2.dev}/include/libxml2"
-    '';
+    NIX_CFLAGS_COMPILE = [ "-I${libxml2.dev}/include/libxml2" ];
+
     configureFlags = [
       "--with-openssl"
       "--with-libxml"
