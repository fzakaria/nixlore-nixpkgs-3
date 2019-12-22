From: "Ivar" <ivar.scholten@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] Drop unpackphase
Date: Sun, 22 Dec 2019 17:04:45 +0000
Message-ID: <76180.patch.fd0df9fd9120@nixpkgs.nixlore.dev>
In-Reply-To: <76180@nixpkgs.nixlore.dev>
References: <76180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76180/commits/fd0df9fd91204879ca48073d8272edf5ad38e571
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/drivers/xp-pen-g430/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/misc/drivers/xp-pen-g430/default.nix b/pkgs/misc/drivers/xp-pen-g430/default.nix
index 881eb9669d52..88f1daaa18ba 100644
--- a/pkgs/misc/drivers/xp-pen-g430/default.nix
+++ b/pkgs/misc/drivers/xp-pen-g430/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchzip, tar, autoPatchelfHook, libusb1, libX11, libXtst, qtbase, libglvnd }:
+{ stdenv, fetchzip, autoPatchelfHook, libusb1, libX11, libXtst, qtbase, libglvnd }:
 stdenv.mkDerivation rec {
   name = "xp-pen-G430";
   version = "20190820";
@@ -6,10 +6,9 @@ stdenv.mkDerivation rec {
   src = fetchzip {
     url = "https://download01.xp-pen.com/file/2019/08/Linux%20Beta%20Driver(${version}).zip";
     sha256 = "091kfqxxj90pdmwncgfl8ldi70pdhwryh3cls30654983m8cgnby";
-  };
+  } + ./Linux_Pentablet_V1.3.0.0.tar.gz;
 
   nativeBuildInputs = [
-    tar
     autoPatchelfHook
   ];
 
@@ -22,10 +21,6 @@ stdenv.mkDerivation rec {
     stdenv.cc.cc.lib
   ];
 
-  unpackPhase = ''
-    tar -xzf Linux_Pentablet_V1.3.0.0.tar.gz
-  '';
-
   installPhase = ''
     mkdir -p $out/bin
     cp Linux_Pentablet_V1.3.0.0/Pentablet_Driver Linux_Pentablet_V1.3.0.0/config.xml $out/bin
