From: "Tuomas Tynkkynen" <tuomas@tuxera.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] read-edid: Only depend on libx86 on x86
Date: Mon, 13 Nov 2017 04:21:02 +0000
Message-ID: <31585.patch.1fa906b417de@nixpkgs.nixlore.dev>
In-Reply-To: <31585@nixpkgs.nixlore.dev>
References: <31585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31585/commits/1fa906b417dec266514b4539858de3512a98e754
X-GitHub-Login: jascase901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 681c8006f5ea89f949880b6bc05d29a5422c6320)
---
 pkgs/os-specific/linux/read-edid/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/read-edid/default.nix b/pkgs/os-specific/linux/read-edid/default.nix
index fdf2c4c9f12b..3e57bbc11bdc 100644
--- a/pkgs/os-specific/linux/read-edid/default.nix
+++ b/pkgs/os-specific/linux/read-edid/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, cmake, libx86 }:
+{ stdenv, lib, fetchurl, cmake, libx86 }:
 
 stdenv.mkDerivation rec {
   name = "read-edid-${version}";
@@ -9,7 +9,10 @@ stdenv.mkDerivation rec {
     sha256 = "0vqqmwsgh2gchw7qmpqk6idgzcm5rqf2fab84y7gk42v1x2diin7";
   };
 
-  buildInputs = [ cmake libx86 ];
+  nativeBuildInputs = [ cmake ];
+  buildInputs = lib.optional (stdenv.isi686 || stdenv.isx86_64) libx86;
+
+  cmakeFlags = [ "-DCLASSICBUILD=${if stdenv.isi686 || stdenv.isx86_64 then "ON" else "OFF"}" ];
 
   patchPhase = ''
     substituteInPlace CMakeLists.txt --replace 'COPYING' 'LICENSE'
