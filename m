From: "Michael Fellinger" <michael.fellinger@xing.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Use mkYarnPackage
Date: Thu, 22 Feb 2018 13:04:20 +0000
Message-ID: <35334.patch.66beeaf76f12@nixpkgs.nixlore.dev>
In-Reply-To: <35334@nixpkgs.nixlore.dev>
References: <35334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35334/commits/66beeaf76f12da2f676236e85703fd52d1bf5cbb
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/patchwork/default.nix      | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/patchwork/default.nix b/pkgs/applications/networking/instant-messengers/patchwork/default.nix
index fd4f806e674c..b579ef9b118f 100644
--- a/pkgs/applications/networking/instant-messengers/patchwork/default.nix
+++ b/pkgs/applications/networking/instant-messengers/patchwork/default.nix
@@ -1,5 +1,5 @@
 { stdenv, writeScriptBin, path, fetchurl, fetchFromGitHub
-, nodejs-8_x, yarn, python, electron }:
+, nodejs-8_x, yarn, mkYarnPackage, python, electron }:
 
 with builtins;
 
@@ -8,17 +8,6 @@ let
 
   nodejs = nodejs-8_x;
 
-  yarn2nix = (import (fetchFromGitHub {
-    owner = "moretea";
-    repo = "yarn2nix";
-    rev = "d6e05a521bd92b2647bb7e853363d234f21b2cfd";
-    sha256 = "1nvpii9p41vrb6zvr8rqcvmycrl6lnzzaif85qj1aavizncgb4wy";
-  }) {
-    inherit nodejs;
-    pkgs = import path {};
-    yarn = yarn.override { inherit nodejs; };
-  });
-
   nodeHeaders = fetchurl {
     url = "https://nodejs.org/download/release/v${nodejs.version}/node-v${nodejs.version}-headers.tar.gz";
     sha256 = "1993kcghzr56zmw5sdj8wr8c42mna25806bcjknfxnh62zl4hwpg";
@@ -31,7 +20,7 @@ let
     sha256 = "16h9ylmlhbszixya5bxm3n6fpdc9gv9zxp0jdr4jd32lr9n3gjbr";
   };
 
-  patchwork = yarn2nix.mkYarnPackage {
+  patchwork = mkYarnPackage {
     name = "patchwork-${version}";
     src = patchworkSource;
     packageJson = "${patchworkSource}/package.json";
