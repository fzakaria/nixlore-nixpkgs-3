From: "ne0phyte" <felix.dietz17@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] avr-gcc-libc: binutils 2.25->2.26,gcc 4.8.4->5.3.0,avr-libc 1.8.1->2.0 All packages updated to support more recent Atmel MCUs.
Date: Thu, 31 Mar 2016 03:43:20 +0000
Message-ID: <14332.patch.98050b6b8e5a@nixpkgs.nixlore.dev>
In-Reply-To: <14332@nixpkgs.nixlore.dev>
References: <14332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14332/commits/98050b6b8e5a810e3760540474e9f8265bac14b6
X-GitHub-Login: ne0phyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/avr-gcc-with-avr-libc/default.nix       | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/misc/avr-gcc-with-avr-libc/default.nix b/pkgs/development/misc/avr-gcc-with-avr-libc/default.nix
index cbd38903aac8..c360c1e51311 100644
--- a/pkgs/development/misc/avr-gcc-with-avr-libc/default.nix
+++ b/pkgs/development/misc/avr-gcc-with-avr-libc/default.nix
@@ -5,21 +5,21 @@ stdenv.mkDerivation {
 
   srcs = [
     (fetchurl {
-        url = "mirror://gnu/binutils/binutils-2.25.tar.bz2";
-        sha256 = "08r9i26b05zcwb9zxb6zllpfdiiicdfsgbpsjlrjmvx3rxjzrpi2";
+        url = "mirror://gnu/binutils/binutils-2.26.tar.bz2";
+        sha256 = "1ngc2h3knhiw8s22l8y6afycfaxr5grviqy7mwvm4bsl14cf9b62";
     })
 
     (fetchurl {
-        url = "mirror://gcc/releases/gcc-4.8.4/gcc-4.8.4.tar.bz2";
-        sha256 = "4a80aa23798b8e9b5793494b8c976b39b8d9aa2e53cd5ed5534aff662a7f8695";
+          url = "mirror://gcc/releases/gcc-5.3.0/gcc-5.3.0.tar.bz2";
+          sha256 = "1ny4smkp5bzs3cp8ss7pl6lk8yss0d9m4av1mvdp72r1x695akxq";
     })
 
     (fetchurl {
-        url = http://download.savannah.gnu.org/releases/avr-libc/avr-libc-1.8.1.tar.bz2;
-        sha256 = "0sd9qkvhmk9av4g1f8dsjwc309hf1g0731bhvicnjb3b3d42l1n3";
+        url = http://download.savannah.gnu.org/releases/avr-libc/avr-libc-2.0.0.tar.bz2;
+        sha256 = "15svr2fx8j6prql2il2fc0ppwlv50rpmyckaxx38d3gxxv97zpdj";
     })
   ];
-  
+
   sourceRoot = ".";
 
   nativeBuildInputs = [ texinfo ];
@@ -28,7 +28,7 @@ stdenv.mkDerivation {
   
   # Make sure we don't strip the libraries in lib/gcc/avr.
   stripDebugList= [ "bin" "avr/bin" "libexec" ];
-  
+ 
   installPhase = ''
     # important, without this gcc won't find the binutils executables
     export PATH=$PATH:$out/bin
