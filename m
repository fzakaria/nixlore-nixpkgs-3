From: "Anthony Cowley" <acowley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Address code review comments
Date: Fri, 12 Oct 2018 18:01:43 +0000
Message-ID: <48278.patch.bc59d86bc8e9@nixpkgs.nixlore.dev>
In-Reply-To: <48278@nixpkgs.nixlore.dev>
References: <48278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48278/commits/bc59d86bc8e97aca347aaa4256e88de84f0848ae
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/avr/gcc/wrapper.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/misc/avr/gcc/wrapper.nix b/pkgs/development/misc/avr/gcc/wrapper.nix
index 075feeee65fa..20eb704bec31 100644
--- a/pkgs/development/misc/avr/gcc/wrapper.nix
+++ b/pkgs/development/misc/avr/gcc/wrapper.nix
@@ -5,13 +5,12 @@ stdenv.mkDerivation rec {
   version = stdenv.lib.strings.getVersion avrgcc-unwrapped.name;
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [ avrgcc-unwrapped avrlibc ];
-  builder = writeText "builder.sh" ''
-    source $stdenv/setup
-    mkdir -p $out/bin $out/lib
+  buildCommand = ''
+    mkdir -p $out/bin $out
     for exe in gcc g++; do
       makeWrapper "${avrgcc-unwrapped}/bin/avr-$exe" "$out/bin/avr-$exe" --add-flags "-B${avrlibc}/avr/lib -isystem ${avrlibc}/avr/include"
     done
-    ln -s ${avrgcc-unwrapped}/lib/* $out/lib
+    ln -s ${avrgcc-unwrapped}/lib $out/
   '';
   meta = with stdenv.lib; {
     description = "GNU Compiler Collection, version ${version} for AVR microcontrollers";
