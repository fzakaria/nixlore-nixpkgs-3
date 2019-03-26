From: "Aaron Lindsay" <aerialx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] fixup! msp430: vendor header package
Date: Tue, 26 Mar 2019 04:53:35 +0000
Message-ID: <58330.patch.9785df65dad2@nixpkgs.nixlore.dev>
In-Reply-To: <58330@nixpkgs.nixlore.dev>
References: <58330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58330/commits/9785df65dad2be4d3225619c7b7a41ddf57748ac
X-GitHub-Login: AerialX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/msp430/gcc-support.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/misc/msp430/gcc-support.nix b/pkgs/development/misc/msp430/gcc-support.nix
index 8e3bfd7a1dc2..297ae41bfe86 100644
--- a/pkgs/development/misc/msp430/gcc-support.nix
+++ b/pkgs/development/misc/msp430/gcc-support.nix
@@ -12,7 +12,7 @@ in stdenvNoCC.mkDerivation {
 
   buildCommand = ''
     install -Dm0644 -t $out/lib $src/include/*.ld
-    install -Dm0644 -t $out/include $src/include/*.h
+    install -Dm0644 -t $out/include $src/include/*.h $src/include/devices.csv
 
     # appease bintoolsWrapper_addLDVars, search path needed for ld scripts
     touch $out/lib/lib
@@ -20,7 +20,7 @@ in stdenvNoCC.mkDerivation {
 
   meta = with stdenvNoCC.lib; {
     description = ''
-      Development headers and linker scripts for TI MSP430 microcontrollers.
+      Development headers and linker scripts for TI MSP430 microcontrollers
     '';
     homepage = https://www.ti.com/tool/msp430-gcc-opensource;
     license = licenses.bsd3;
