From: "Emery Hemingway" <emery@vfemail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] pythonPackages.trezor: initial package
Date: Tue, 31 Mar 2015 20:34:10 +0000
Message-ID: <7110.patch.8a0902a32a36@nixpkgs.nixlore.dev>
In-Reply-To: <7110@nixpkgs.nixlore.dev>
References: <7110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7110/commits/8a0902a32a3678171c262644a4c56c976c865e18
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 65 ++++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0ed097285007..82906a04631b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7542,6 +7542,30 @@ let
   };
 
 
+  hidapi =
+  let rev = "78722d3c6c028cd66e3ecc1ee9fa03e63e671de9"; in
+  buildPythonPackage rec {
+    name = "hidapi-${builtins.substring 0 7 rev}";
+    buildInputs = [ self.cython pkgs.libusb1 ];
+    # Use fetchgit to retrieve submodules
+    src = pkgs.fetchgit {
+      url = https://github.com/trezor/cython-hidapi.git;
+      inherit rev;
+      sha256 = "0h093m351yzyl22zg5f4smi21d030diizc1dyq5c6ksjzchxdirl";
+    };
+    postPatch =
+      ''
+        substituteInPlace setup.py \
+            --replace /usr/include/libusb-1.0 ${pkgs.libusb1}/include/libusb-1.0
+       '';
+    meta = with stdenv.lib;
+      { description = "A Cython interface to the HIDAPI from https://github.com/signal11/hidapi";
+        license = licenses.free;
+        maintainer = [ maintainers.emery ];
+      };
+  };
+
+
   htmllaundry = buildPythonPackage rec {
     name = "htmllaundry-2.0";
 
@@ -9068,6 +9092,25 @@ let
     };
   };
 
+
+  mnemonic =
+  let rev = "9973afdf4a9d37b7cbac4069723889eeee0e0d2a"; in
+  buildPythonPackage rec {
+    name = "mnemonic-${builtins.substring 0 7 rev}";
+    propagatedBuildInputs = with self; [ pbkdf2 ];
+    src = pkgs.fetchFromGitHub {
+      owner = "trezor";
+      repo = "python-mnemonic";
+      inherit rev;
+      sha256 = "1zj7k3b7070snl5mnbyl866nkzxf99hjkay5cw44yhkgs0xdvwsh";
+    };
+    meta = with stdenv.lib;
+      { license = licenses.mit;
+        maintainer = [ maintainers.emery ];
+      };
+  };
+
+
   mock = buildPythonPackage (rec {
     name = "mock-1.3.0";
 
@@ -17356,6 +17399,28 @@ let
     };
   };
 
+
+  trezor =
+  let rev = "c47065fb11fa9e064a91eb77088d1adbc040e413"; in
+  buildPythonPackage {
+    name = "trezor-20150317-${builtins.substring 0 7 rev}";
+    propagatedBuildInputs = with self; [ hidapi mnemonic protobuf2_5 ecdsa ];
+    src = pkgs.fetchFromGitHub {
+      owner = "trezor";
+      repo = "python-trezor";
+      inherit rev;
+      sha256 = "1xzkvr3w2war15705j97vzp6c80djza5kdq0qx2c178pc3qq7yq7";
+    };
+    doCheck = false;
+    meta = with stdenv.lib;
+      { description = "Client side implementation for TREZOR-compatible Bitcoin hardware wallets.";
+        homepage = https://github.com/trezor/python-trezor;
+        license = licenses.lgpl3;
+        maintainer = [ maintainers.emery ];
+      };
+  };
+
+
   smmap = buildPythonPackage rec {
     name = "smmap-0.8.2";
     disabled = isPy3k || isPyPy;  # next release will have py3k/pypy support
