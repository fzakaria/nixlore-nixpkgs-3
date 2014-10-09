From: "Francesco Lazzarino" <flazzarino@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jq builds on darwin
Date: Thu, 09 Oct 2014 17:06:17 +0000
Message-ID: <4443.patch.9db29d7e5b40@nixpkgs.nixlore.dev>
In-Reply-To: <4443@nixpkgs.nixlore.dev>
References: <4443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4443/commits/9db29d7e5b4073b5e4417113363b96643d16c865
X-GitHub-Login: flazz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/jq/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/jq/default.nix b/pkgs/development/tools/jq/default.nix
index 8194ffc22a81..76e74d7623e9 100644
--- a/pkgs/development/tools/jq/default.nix
+++ b/pkgs/development/tools/jq/default.nix
@@ -28,6 +28,6 @@ stdenv.mkDerivation {
     description = ''A lightweight and flexible command-line JSON processor'';
     license = stdenv.lib.licenses.mit ;
     maintainers = [stdenv.lib.maintainers.raskin];
-    platforms = stdenv.lib.platforms.linux;
+    platforms = stdenv.lib.platforms.linux ++ stdenv.lib.platforms.darwin;
   };
 }
