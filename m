From: "Aaron Lindsay" <aerialx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msp430GccSupport: 1.206 -> 1.207
Date: Tue, 02 Jul 2019 23:03:33 +0000
Message-ID: <64203.patch.3cbc97694b43@nixpkgs.nixlore.dev>
In-Reply-To: <64203@nixpkgs.nixlore.dev>
References: <64203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64203/commits/3cbc97694b430ed1391e006c40766ea438d3ad32
X-GitHub-Login: AerialX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/msp430/gcc-support.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/misc/msp430/gcc-support.nix b/pkgs/development/misc/msp430/gcc-support.nix
index a6f84bc86d7d..36dbce6bdfdf 100644
--- a/pkgs/development/misc/msp430/gcc-support.nix
+++ b/pkgs/development/misc/msp430/gcc-support.nix
@@ -1,13 +1,13 @@
 { stdenvNoCC, fetchzip }:
 
 let
-  mspgccVersion = "6_1_0_0";
-  version = "1.206";
-in stdenvNoCC.mkDerivation {
-  name = "msp430-gcc-support-files-${version}";
+  mspgccVersion = "6_1_1_0";
+in stdenvNoCC.mkDerivation rec {
+  pname = "msp430-gcc-support-files";
+  version = "1.207";
   src = fetchzip {
     url = "http://software-dl.ti.com/msp430/msp430_public_sw/mcu/msp430/MSPGCC/${mspgccVersion}/exports/msp430-gcc-support-files-${version}.zip";
-    sha256 = "0h297jms3gkmdcqmfpr3cg6v9wxnms34qbwvwl2fkmrz20vk766q";
+    sha256 = "1gyi9zc5vh9c1lxd22dwvk6b17dcd17hah2rayr062p4l51kzam1";
   };
 
   buildCommand = ''
