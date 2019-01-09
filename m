From: "Ding Xiang Fei" <dingxiangfei2009@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] add libnss to elm runtime dependencies
Date: Wed, 09 Jan 2019 06:49:54 +0000
Message-ID: <53690.patch.23bbd12dfa5e@nixpkgs.nixlore.dev>
In-Reply-To: <53690@nixpkgs.nixlore.dev>
References: <53690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53690/commits/23bbd12dfa5e20bb6b9b16c00c82c347e1599b25
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../concourse/assets/main/default.nix                    | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/main/default.nix b/pkgs/development/tools/continuous-integration/concourse/assets/main/default.nix
index 52830f4c76c9..5b92b832f784 100644
--- a/pkgs/development/tools/continuous-integration/concourse/assets/main/default.nix
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/main/default.nix
@@ -1,22 +1,25 @@
 {
+  cacert,
   gmp,
+  mkYarnPackage,
   nodePackages,
+  nss,
   patchelf,
   src,
   stdenv,
   zlib,
-  mkYarnPackage,
 }:
 mkYarnPackage {
   name = "concourse-main-assets";
-  nativeBuildInputs = [ nodePackages.yarn patchelf ];
+  nativeBuildInputs = [ nodePackages.yarn patchelf cacert ];
+  buildInputs = [ cacert ];
   inherit src;
   yarnNix = ./yarn.nix;
   pkgConfig = {
     elm = {
       postInstall = ''
         find . -type f -executable -exec patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" {} \;
-        find . -type f -executable -exec patchelf --set-rpath "${gmp}/lib:${zlib}/lib" {} \;
+        find . -type f -executable -exec patchelf --set-rpath "${gmp}/lib:${zlib}/lib:${nss}/lib" {} \;
       '';
     };
   };
