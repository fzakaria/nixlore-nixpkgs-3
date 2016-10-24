From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] openblas: silence warnings on darwin
Date: Mon, 24 Oct 2016 01:22:56 +0000
Message-ID: <19816.patch.a8eb57d953be@nixpkgs.nixlore.dev>
In-Reply-To: <19816@nixpkgs.nixlore.dev>
References: <19816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19816/commits/a8eb57d953be65b86d1ba2cb583de513f4ac0a4b
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this one gets a lot of build time warnings like:

ld: warning: object file (/tmp/strip.2OzFn8) was built for newer OSX
version (10.9) than being linked (10.7)
---
 pkgs/development/libraries/science/math/openblas/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
index 0cc79f6b44bc..3893875a2347 100644
--- a/pkgs/development/libraries/science/math/openblas/default.nix
+++ b/pkgs/development/libraries/science/math/openblas/default.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation {
   makeFlags =
     (if local then localFlags else genericFlags)
     ++
-    optionals stdenv.isDarwin ["MACOSX_DEPLOYMENT_TARGET=10.9"]
+    optionals stdenv.isDarwin ["MACOSX_DEPLOYMENT_TARGET=10.7"]
     ++
     [
       "FC=gfortran"
