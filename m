From: "Craig Hall" <ch9871@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ocl-icd: 2.2.10 -> 2.2.12
Date: Tue, 02 Jul 2019 22:51:26 +0000
Message-ID: <64201.patch.0fe20d048e36@nixpkgs.nixlore.dev>
In-Reply-To: <64201@nixpkgs.nixlore.dev>
References: <64201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64201/commits/0fe20d048e36f25edda15aa8f10b9e0caca8373f
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ocl-icd/default.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/ocl-icd/default.nix b/pkgs/development/libraries/ocl-icd/default.nix
index 1b9107b29e1b..846de9826d07 100644
--- a/pkgs/development/libraries/ocl-icd/default.nix
+++ b/pkgs/development/libraries/ocl-icd/default.nix
@@ -2,25 +2,24 @@
 
 stdenv.mkDerivation rec {
   name = "ocl-icd-${version}";
-  version = "2.2.10";
+  version = "2.2.12";
 
   src = fetchFromGitHub {
     owner = "OCL-dev";
     repo = "ocl-icd";
-    rev = "v${version}";
-    sha256 = "1cvay1lif71v60hhgyicc25ysy9ifh3da1gp12ri5klyvx4jj3ji";
+    # Only doc changes since release version
+    rev = "b5880e5cfcedfb104681790d3f43d141845d8e36";
+    sha256 = "18wpqm28c094c1pgizvnf5nw59s722nlkr775hqjvr1hlnynlkmd";
   };
 
   nativeBuildInputs = [ addOpenGLRunpath autoconf automake libtool ruby ];
 
   buildInputs = [ opencl-headers ];
 
-  postPatch = ''
-    sed -i 's,"/etc/OpenCL/vendors","${addOpenGLRunpath.driverLink}/etc/OpenCL/vendors",g' ocl_icd_loader.c
-  '';
-
   preConfigure = "./bootstrap";
 
+  configureFlags = [ "--enable-custom-vendordir=${addOpenGLRunpath.driverLink}/etc/OpenCL/vendors" ];
+
   # Set RUNPATH so that driver libraries in /run/opengl-driver(-32)/lib can be found.
   # See the explanation in addOpenGLRunpath.
   postFixup = ''
