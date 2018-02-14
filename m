From: "Svein Ove Aas" <sveina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nginx-config-formatter: Bump to version 2017-07-26
Date: Wed, 14 Feb 2018 22:21:34 +0000
Message-ID: <34985.patch.47aa53723948@nixpkgs.nixlore.dev>
In-Reply-To: <34985@nixpkgs.nixlore.dev>
References: <34985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34985/commits/47aa537239483fa539b11a87a2a3079b62c9dad4
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the nginx test failure.
---
 pkgs/tools/misc/nginx-config-formatter/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/nginx-config-formatter/default.nix b/pkgs/tools/misc/nginx-config-formatter/default.nix
index 37218f848684..421d886a9a88 100644
--- a/pkgs/tools/misc/nginx-config-formatter/default.nix
+++ b/pkgs/tools/misc/nginx-config-formatter/default.nix
@@ -1,14 +1,14 @@
 { stdenv, fetchFromGitHub, python3 }:
 
 stdenv.mkDerivation rec {
-  version = "2016-06-16";
+  version = "2017-07-26";
   name = "nginx-config-formatter-${version}";
 
   src = fetchFromGitHub {
     owner = "1connect";
     repo = "nginx-config-formatter";
-    rev = "fe5c77d2a503644bebee2caaa8b222c201c0603d";
-    sha256 = "0akpkbq5136k1i1z1ls6yksis35hbr70k8vd10laqwvr1jj41bga";
+    rev = "f5a26225bd7ad5ea97fc6f681cc66fef2f43d5b6";
+    sha256 = "1wm6dfn797fdwjp6cpy70ngws6m9bh64xi1vinm43b3qms81cnb9";
   };
 
   buildInputs = [ python3 ];
