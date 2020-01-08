From: "stolyaroleh" <stolyaroleh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost170: Fix cmake files
Date: Wed, 08 Jan 2020 18:06:42 +0000
Message-ID: <73940.c572188168@nixpkgs.nixlore.dev>
In-Reply-To: <73940@nixpkgs.nixlore.dev>
References: <73940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73940#issuecomment-572188168
X-GitHub-Login: stolyaroleh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following patch works for me:
```
diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
index 82bcd49592d..edc9c27c543 100644
--- a/pkgs/development/libraries/boost/generic.nix
+++ b/pkgs/development/libraries/boost/generic.nix
@@ -72,7 +72,8 @@ let
     "link=${link}"
     "-sEXPAT_INCLUDE=${expat.dev}/include"
     "-sEXPAT_LIBPATH=${expat.out}/lib"
-
+  ] ++ optionals (versionAtLeast version "1.70") [
+    "--cmakedir=$dev/lib/cmake"
     # TODO: make this unconditional
   ] ++ optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
     "address-model=${toString stdenv.hostPlatform.parsed.cpu.bits}"
@@ -183,6 +184,16 @@ stdenv.mkDerivation {
       -exec sed '1s/^\xef\xbb\xbf//;1i#line 1 "{}"' -i '{}' \;
   '' + optionalString (stdenv.hostPlatform.libc == "msvcrt") ''
     $RANLIB "$out/lib/"*.a
+  '' + optionalString (versionAtLeast version "1.70") ''
+    for file in "$dev/lib/cmake/"*/*-config.cmake; do
+      sed -i -e \
+        " \
+        s|get_filename_component(_BOOST_CMAKEDIR .*)|set(_BOOST_CMAKEDIR \"$dev/lib/cmake\")|g; \
+        s|get_filename_component(_BOOST_INCLUDEDIR .*)|set(_BOOST_INCLUDEDIR \"$dev/include\")|g; \
+        s|get_filename_component(_BOOST_LIBDIR .*)|set(_BOOST_LIBDIR \"$out/lib\")|g; \
+        " \
+        "$file"
+    done
   '';
 
   outputs = [ "out" "dev" ];
```
