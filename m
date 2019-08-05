From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve sequoia package expression
Date: Mon, 05 Aug 2019 09:37:54 +0000
Message-ID: <65724.c518162291@nixpkgs.nixlore.dev>
In-Reply-To: <65724@nixpkgs.nixlore.dev>
References: <65724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65724#issuecomment-518162291
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar I believe this should do what we need

patch
```diff
diff --git a/pkgs/tools/security/sequoia/default.nix b/pkgs/tools/security/sequoia/default.nix
index 9f2a5ee4ddd..a71cd4aec2f 100644
--- a/pkgs/tools/security/sequoia/default.nix
+++ b/pkgs/tools/security/sequoia/default.nix
@@ -18,6 +18,8 @@ rustPlatform.buildRustPackage rec {
     sha256 = "13dzwdzz33dy2lgnznsv8wqnw2501f2ggrkfwpqy5x6d1kgms8rj";
   };
 
+  cargoSha256 = "1zcnkpzcar3a2fk2rn3i3nb70b59ds9fpfa44f15r3aaxajsdhdi";
+
   nativeBuildInputs = [
     pkgconfig
     cargo
@@ -26,11 +28,13 @@ rustPlatform.buildRustPackage rec {
     llvmPackages.libclang
     llvmPackages.clang
   ];
+
   checkInputs = lib.optionals pythonSupport [
     pythonPackages.pytest
     pythonPackages.pytestrunner
     pythonPackages.setuptools
   ];
+
   buildInputs = [
     openssl
     sqlite
@@ -38,10 +42,20 @@ rustPlatform.buildRustPackage rec {
     capnproto
     ensureNewerSourcesForZipFilesHook
   ]
-    ++ lib.optionals pythonSupport [pythonPackages.python pythonPackages.cffi]
+    ++ lib.optionals pythonSupport [ pythonPackages.python pythonPackages.cffi ]
     ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ]
   ;
 
+  makeFlags = [
+    "PREFIX=${placeholder ''out''}"
+  ];
+
+  installFlags = lib.optionals (!pythonSupport) [
+    "PYTHON=disable"
+  ] ++ lib.optionals pythonSupport [
+    "PYTHONPATH=${placeholder ''out''}/${pythonPackages.python.sitePackages}:$PYTHONPATH"
+  ];
+
   LIBCLANG_PATH = "${llvmPackages.libclang}/lib";
 
   preConfigure = ''
@@ -55,21 +69,11 @@ rustPlatform.buildRustPackage rec {
       --replace '-O0 -g -Wall -Werror' '-g'
   '';
 
-  buildPhase = ''
-    make PREFIX=$out build
-  '';
-  checkPhase = ''
-    make check
-  '';
-
-  # Python bindings are enabled by default in the source distribution
-  installPhase = if pythonSupport then ''
-    make PREFIX=$out PYTHONPATH=$out/${pythonPackages.python.sitePackages}:$PYTHONPATH install
-  '' else ''
-    make PREFIX=$out PYTHON=disable install
-  '';
-
-  cargoSha256 = "1zcnkpzcar3a2fk2rn3i3nb70b59ds9fpfa44f15r3aaxajsdhdi";
+  # Don't use buildRustPackage phases, only use it for rust deps setup
+  configurePhase = null;
+  buildPhase = null;
+  checkPhase = null;
+  installPhase = null;
 
   meta = with stdenv.lib; {
     description = "A cool new OpenPGP implementation";

```
Though it did fail to build
```
make -Copenpgp-ffi build-release
make[1]: Entering directory '/build/source/openpgp-ffi'
sed -e 's|VERSION|0.9.0|g' -e 's|PREFIX|/build/source/openpgp-ffi|g' -e 's|libdir=.*|libdir=/build/source/target/release|g' sequoia-openpgp.pc.in > /build/source/target/release/sequoia-openpgp.pc
make[1]: Leaving directory '/build/source/openpgp-ffi'
make -Cffi build-release
make[1]: Entering directory '/build/source/ffi'
make -Clang/python build-release
make[2]: Entering directory '/build/source/ffi/lang/python'
rm -f .stamp-build
python3 setup.py clean
Traceback (most recent call last):
  File "setup.py", line 1, in <module>
    from setuptools import setup, find_packages
ModuleNotFoundError: No module named 'setuptools'
make[2]: *** [Makefile:62: .stamp-build-release] Error 1
make[2]: Leaving directory '/build/source/ffi/lang/python'
make[1]: *** [Makefile:61: build-release] Error 2
make[1]: Leaving directory '/build/source/ffi'
make: *** [Makefile:81: build-release] Error 2
builder for '/nix/store/k3p824m22p9qbsf0513mc72yxyym2n52-sequoia-0.9.0.drv' failed with exit code 2
error: build of '/nix/store/k3p824m22p9qbsf0513mc72yxyym2n52-sequoia-0.9.0.drv' failed
```
```
ModuleNotFoundError: No module named 'setuptools'
```
so it looks python related.
