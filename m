From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/25] Add amdapp-sdk
Date: Fri, 05 Apr 2013 18:24:28 +0000
Message-ID: <450.patch.682f9a7365d6@nixpkgs.nixlore.dev>
In-Reply-To: <450@nixpkgs.nixlore.dev>
References: <450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450/commits/682f9a7365d6de42ec39ee5fb02595596f9c0068
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../01-remove-aparapi-samples.patch           | 10 +++
 pkgs/development/misc/amdapp-sdk/default.nix  | 63 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 75 insertions(+)
 create mode 100644 pkgs/development/misc/amdapp-sdk/01-remove-aparapi-samples.patch
 create mode 100644 pkgs/development/misc/amdapp-sdk/default.nix

diff --git a/pkgs/development/misc/amdapp-sdk/01-remove-aparapi-samples.patch b/pkgs/development/misc/amdapp-sdk/01-remove-aparapi-samples.patch
new file mode 100644
index 000000000000..f474f76f01e4
--- /dev/null
+++ b/pkgs/development/misc/amdapp-sdk/01-remove-aparapi-samples.patch
@@ -0,0 +1,10 @@
+--- samples/Makefile	2012-11-29 05:58:48.000000000 +0100
++++ samples/Makefile	2012-12-30 20:13:30.926576277 +0100
+@@ -3,7 +3,6 @@
+ include $(DEPTH)/make/openclsdkdefs.mk 
+ 
+ SUBDIRS = opencl 
+-SUBDIRS += aparapi 
+ ifneq ($(OS), lnx)
+ SUBDIRS += C++Amp
+ ifeq ($(BITS), 64)
diff --git a/pkgs/development/misc/amdapp-sdk/default.nix b/pkgs/development/misc/amdapp-sdk/default.nix
new file mode 100644
index 000000000000..69fbbf60e381
--- /dev/null
+++ b/pkgs/development/misc/amdapp-sdk/default.nix
@@ -0,0 +1,63 @@
+{ fetchurl, stdenv, makeWrapper, perl, mesa, xorg }:
+
+# TODO: Add support for x86
+assert stdenv.system == "x86_64-linux";
+
+stdenv.mkDerivation rec {
+  version = "2.8";
+  name = "amdapp-sdk-${version}";
+
+  src = fetchurl {
+    url = "http://developer.amd.com/wordpress/media/2012/11/AMD-APP-SDK-v${version}-lnx64.tgz";
+    sha256 = "d9c120367225bb1cd21abbcf77cb0a69cfb4bb6932d0572990104c566aab9681";
+  };
+
+  # TODO: Add optional aparapi support
+  patches = [ ./01-remove-aparapi-samples.patch ];
+
+  patchFlags = "-p0";
+  buildInputs = [ makeWrapper perl mesa xorg.libX11 xorg.libXext xorg.libXaw xorg.libXi ];
+  NIX_LDFLAGS = "-lX11 -lXext -lXmu -lXi";
+  doCheck = false;
+
+  unpackPhase = ''
+    tar xvzf $src
+    tar xf AMD-APP-SDK-v${version}-RC-lnx64.tgz
+    cd AMD-APP-SDK-v${version}-RC-lnx64
+  '';
+
+  installPhase = ''
+    #Install SDK
+    mkdir -p $out
+    cp -r {docs,include} "$out/"
+    mkdir -p "$out/"{bin,lib,samples/opencl/bin}
+    cp -r "./bin/x86_64/clinfo" "$out/bin/clinfo"
+    cp -r "./lib/x86_64/"* "$out/lib/"
+    find ./samples/opencl/ -mindepth 1 -maxdepth 1 -type d -not -name bin -exec cp -r {} "$out/samples/opencl" \;
+    cp -r "./samples/opencl/bin/x86_64/"* "$out/samples/opencl/bin"
+
+    #Register ICD
+    mkdir -p "$out/etc/OpenCL/vendors"
+    echo "$out/lib/libamdocl64.so" > "$out/etc/OpenCL/vendors/amd.icd"
+    # The OpenCL ICD specifications: http://www.khronos.org/registry/cl/extensions/khr/cl_khr_icd.txt
+
+    #Install includes
+    mkdir -p "$out/usr/include/"{CAL,OpenVideo}
+    install -m644 './include/OpenVideo/'{OVDecode.h,OVDecodeTypes.h} "$out/usr/include/OpenVideo/"
+
+    #Create wrappers
+    wrapProgram "$out/bin/clinfo" --prefix LD_LIBRARY_PATH ":" "$out/lib"
+
+    #Fix modes
+    find "$out/" -type f -exec chmod 644 {} \;
+    chmod -R 755 "$out/bin/"
+    find "$out/samples/opencl/bin" -type f -not -name "*.*" -exec chmod 755 {} \;
+  '';
+
+  meta = {
+    description = "AMD Accelerated Parallel Processing (APP) SDK, with OpenCL 1.2 support";
+    homepage = http://developer.amd.com/tools/heterogeneous-computing/amd-accelerated-parallel-processing-app-sdk/;
+    license = "unfree";
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c1d8e39597c0..b387ca65316b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2997,6 +2997,8 @@ let
       inherit fetchurl stdenv cabextract;
     });
 
+  amdappsdk = callPackage ../development/misc/amdapp-sdk { };
+
 
   ### DEVELOPMENT / TOOLS
 
