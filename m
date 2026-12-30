From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] opencv: enable structuredAttrs
Date: Wed, 30 Dec 2026 11:44:31 +0000
Message-ID: <609401.patch.be366ad8df56@nixpkgs.nixlore.dev>
In-Reply-To: <609401@nixpkgs.nixlore.dev>
References: <609401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609401/commits/be366ad8df56566b6b37944b65e661694442bfd1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opencv/4.x.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index 54b2e6e1b717..81b33fb1693f 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -333,7 +333,7 @@ effectiveStdenv.mkDerivation {
     installExtraFile ade
     + optionalString enableIpp (installExtraFiles ippicv)
     + (optionalString buildContrib ''
-      cmakeFlagsArray+=("-DOPENCV_EXTRA_MODULES_PATH=$NIX_BUILD_TOP/${src.name}/opencv_contrib")
+      cmakeFlags+=("-DOPENCV_EXTRA_MODULES_PATH=$NIX_BUILD_TOP/${src.name}/opencv_contrib")
 
       ${installExtraFiles vgg}
       ${installExtraFiles boostdesc}
@@ -630,6 +630,8 @@ effectiveStdenv.mkDerivation {
     "cv2.sfm"
   ];
 
+  __structuredAttrs = true;
+
   passthru = {
     cudaSupport = enableCuda;
 
