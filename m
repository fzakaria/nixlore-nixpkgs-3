From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/25] amdappsdk: Add different versions, for performance issues
Date: Fri, 05 Apr 2013 18:24:45 +0000
Message-ID: <450.patch.37392a24dc8e@nixpkgs.nixlore.dev>
In-Reply-To: <450@nixpkgs.nixlore.dev>
References: <450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450/commits/37392a24dc8ea331a5e76ce40a6c7b0042d9a6e9
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/amdapp-sdk/2.6.nix     | 78 ++++++++++++++++++++
 pkgs/development/misc/amdapp-sdk/2.7.nix     | 78 ++++++++++++++++++++
 pkgs/development/misc/amdapp-sdk/2.8.nix     | 78 ++++++++++++++++++++
 pkgs/development/misc/amdapp-sdk/default.nix | 70 ------------------
 pkgs/top-level/all-packages.nix              | 11 ++-
 5 files changed, 243 insertions(+), 72 deletions(-)
 create mode 100644 pkgs/development/misc/amdapp-sdk/2.6.nix
 create mode 100644 pkgs/development/misc/amdapp-sdk/2.7.nix
 create mode 100644 pkgs/development/misc/amdapp-sdk/2.8.nix
 delete mode 100644 pkgs/development/misc/amdapp-sdk/default.nix

diff --git a/pkgs/development/misc/amdapp-sdk/2.6.nix b/pkgs/development/misc/amdapp-sdk/2.6.nix
new file mode 100644
index 000000000000..bff5767a4caa
--- /dev/null
+++ b/pkgs/development/misc/amdapp-sdk/2.6.nix
@@ -0,0 +1,78 @@
+
+{ stdenv, fetchurl, makeWrapper, perl, mesa, xorg }:
+
+stdenv.mkDerivation rec {
+  version = "2.6";
+  name = "amdapp-sdk-${version}";
+
+  src = if stdenv.system == "x86_64-linux" then fetchurl {
+    url = "http://download2-developer.amd.com/amd/APPSDK/AMD-APP-SDK-v${version}-lnx64.tgz";
+    sha256 = "1fj55358s4blxq9bp77k07gqi22n5nfkzwjkbdc62gmy1zxxlhih";
+  } else if stdenv.system == "i686-linux" then fetchurl {
+    url = "http://download2-developer.amd.com/amd/APPSDK/AMD-APP-SDK-v${version}-lnx32.tgz";
+    sha256 = "99610737f21b2f035e0eac4c9e776446cc4378a614c7667de03a82904ab2d356";
+  } else
+    throw "System not supported";
+
+  bits = if stdenv.system == "x86_64-linux" then "64"
+         else "32";
+
+  arch = if stdenv.system == "x86_64-linux" then "x86_64"
+         else "x86";
+
+  # TODO: Add optional aparapi support
+  # patches = [ ./01-remove-aparapi-samples.patch ];
+
+  patchFlags = "-p0";
+  buildInputs = [ makeWrapper perl mesa xorg.libX11 xorg.libXext xorg.libXaw xorg.libXi ];
+  propagatedBuildInputs = [ stdenv.gcc ];
+  NIX_LDFLAGS = "-lX11 -lXext -lXmu -lXi";
+  doCheck = false;
+
+  unpackPhase = ''
+    tar xvzf $src
+    tar xf AMD-APP-SDK-v${version}-RC3-lnx${bits}.tgz
+    cd AMD-APP-SDK-v${version}-RC3-lnx${bits}
+  '';
+
+  installPhase = ''
+    #Install SDK
+    mkdir -p $out
+    cp -r {docs,include} "$out/"
+    mkdir -p "$out/"{bin,lib,samples/opencl/bin}
+    cp -r "./bin/${arch}/clinfo" "$out/bin/clinfo"
+    cp -r "./lib/${arch}/"* "$out/lib/"
+    find ./samples/opencl/ -mindepth 1 -maxdepth 1 -type d -not -name bin -exec cp -r {} "$out/samples/opencl" \;
+    cp -r "./samples/opencl/bin/${arch}/"* "$out/samples/opencl/bin"
+
+    #Register ICD
+    mkdir -p "$out/etc/OpenCL/vendors"
+    echo "$out/lib/libamdocl${bits}.so" > "$out/etc/OpenCL/vendors/amd.icd"
+    # The OpenCL ICD specifications: http://www.khronos.org/registry/cl/extensions/khr/cl_khr_icd.txt
+
+    #Install includes
+    mkdir -p "$out/usr/include/"{CAL,OpenVideo}
+    install -m644 './include/OpenVideo/'{OVDecode.h,OVDecodeTypes.h} "$out/usr/include/OpenVideo/"
+
+    #Create wrappers
+    patchelf --set-interpreter "$(cat $NIX_GCC/nix-support/dynamic-linker)" $out/bin/clinfo
+    patchelf --set-rpath ${stdenv.gcc.gcc}/lib64:${stdenv.gcc.gcc}/lib $out/bin/clinfo
+    for f in $(find "$out/samples/opencl/bin/" -type f -not -name "*.*");
+    do
+      wrapProgram "$f" --prefix PATH ":" "${stdenv.gcc}/bin"
+    done
+
+    #Fix modes
+    find "$out/" -type f -exec chmod 644 {} \;
+    chmod -R 755 "$out/bin/"
+    find "$out/samples/opencl/bin/" -type f -name ".*" -exec chmod 755 {} \;
+    find "$out/samples/opencl/bin/" -type f -not -name "*.*" -exec chmod 755 {} \;
+  '';
+
+  meta = {
+    description = "AMD Accelerated Parallel Processing (APP) SDK, with OpenCL 1.2 support";
+    homepage = http://developer.amd.com/tools/heterogeneous-computing/amd-accelerated-parallel-processing-app-sdk/;
+    license = stdenv.lib.licenses.amd;
+    platforms = [ "i686-linux" "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/development/misc/amdapp-sdk/2.7.nix b/pkgs/development/misc/amdapp-sdk/2.7.nix
new file mode 100644
index 000000000000..24f3fcfd6c5b
--- /dev/null
+++ b/pkgs/development/misc/amdapp-sdk/2.7.nix
@@ -0,0 +1,78 @@
+
+{ stdenv, fetchurl, makeWrapper, perl, mesa, xorg }:
+
+stdenv.mkDerivation rec {
+  version = "2.7";
+  name = "amdapp-sdk-${version}";
+
+  src = if stdenv.system == "x86_64-linux" then fetchurl {
+    url = "http://download2-developer.amd.com/amd/APPSDK/AMD-APP-SDK-v${version}-lnx64.tgz";
+    sha256 = "08bi43bgnsxb47vbirh09qy02w7zxymqlqr8iikk9aavfxjlmch1";
+  } else if stdenv.system == "i686-linux" then fetchurl {
+    url = "http://download2-developer.amd.com/amd/APPSDK/AMD-APP-SDK-v${version}-lnx32.tgz";
+    sha256 = "99610737f21b2f035e0eac4c9e776446cc4378a614c7667de03a82904ab2d356";
+  } else
+    throw "System not supported";
+
+  bits = if stdenv.system == "x86_64-linux" then "64"
+         else "32";
+
+  arch = if stdenv.system == "x86_64-linux" then "x86_64"
+         else "x86";
+
+  # TODO: Add optional aparapi support
+  #patches = [ ./01-remove-aparapi-samples.patch ];
+
+  patchFlags = "-p0";
+  buildInputs = [ makeWrapper perl mesa xorg.libX11 xorg.libXext xorg.libXaw xorg.libXi ];
+  propagatedBuildInputs = [ stdenv.gcc ];
+  NIX_LDFLAGS = "-lX11 -lXext -lXmu -lXi";
+  doCheck = false;
+
+  unpackPhase = ''
+    tar xvzf $src
+    tar xf AMD-APP-SDK-v${version}-RC-lnx${bits}.tgz
+    cd AMD-APP-SDK-v${version}-RC-lnx${bits}
+  '';
+
+  installPhase = ''
+    #Install SDK
+    mkdir -p $out
+    cp -r {docs,include} "$out/"
+    mkdir -p "$out/"{bin,lib,samples/opencl/bin}
+    cp -r "./bin/${arch}/clinfo" "$out/bin/clinfo"
+    cp -r "./lib/${arch}/"* "$out/lib/"
+    find ./samples/opencl/ -mindepth 1 -maxdepth 1 -type d -not -name bin -exec cp -r {} "$out/samples/opencl" \;
+    cp -r "./samples/opencl/bin/${arch}/"* "$out/samples/opencl/bin"
+
+    #Register ICD
+    mkdir -p "$out/etc/OpenCL/vendors"
+    echo "$out/lib/libamdocl${bits}.so" > "$out/etc/OpenCL/vendors/amd.icd"
+    # The OpenCL ICD specifications: http://www.khronos.org/registry/cl/extensions/khr/cl_khr_icd.txt
+
+    #Install includes
+    mkdir -p "$out/usr/include/"{CAL,OpenVideo}
+    install -m644 './include/OpenVideo/'{OVDecode.h,OVDecodeTypes.h} "$out/usr/include/OpenVideo/"
+
+    #Create wrappers
+    patchelf --set-interpreter "$(cat $NIX_GCC/nix-support/dynamic-linker)" $out/bin/clinfo
+    patchelf --set-rpath ${stdenv.gcc.gcc}/lib64:${stdenv.gcc.gcc}/lib $out/bin/clinfo
+    for f in $(find "$out/samples/opencl/bin/" -type f -not -name "*.*");
+    do
+      wrapProgram "$f" --prefix PATH ":" "${stdenv.gcc}/bin"
+    done
+
+    #Fix modes
+    find "$out/" -type f -exec chmod 644 {} \;
+    chmod -R 755 "$out/bin/"
+    find "$out/samples/opencl/bin/" -type f -name ".*" -exec chmod 755 {} \;
+    find "$out/samples/opencl/bin/" -type f -not -name "*.*" -exec chmod 755 {} \;
+  '';
+
+  meta = {
+    description = "AMD Accelerated Parallel Processing (APP) SDK, with OpenCL 1.2 support";
+    homepage = http://developer.amd.com/tools/heterogeneous-computing/amd-accelerated-parallel-processing-app-sdk/;
+    license = stdenv.lib.licenses.amd;
+    platforms = [ "i686-linux" "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/development/misc/amdapp-sdk/2.8.nix b/pkgs/development/misc/amdapp-sdk/2.8.nix
new file mode 100644
index 000000000000..a0b9748a7266
--- /dev/null
+++ b/pkgs/development/misc/amdapp-sdk/2.8.nix
@@ -0,0 +1,78 @@
+
+{ stdenv, fetchurl, makeWrapper, perl, mesa, xorg }:
+
+stdenv.mkDerivation rec {
+  version = "2.8";
+  name = "amdapp-sdk-${version}";
+
+  src = if stdenv.system == "x86_64-linux" then fetchurl {
+    url = "http://developer.amd.com/wordpress/media/2012/11/AMD-APP-SDK-v${version}-lnx64.tgz";
+    sha256 = "d9c120367225bb1cd21abbcf77cb0a69cfb4bb6932d0572990104c566aab9681";
+  } else if stdenv.system == "i686-linux" then fetchurl {
+    url = "http://developer.amd.com/wordpress/media/2012/11/AMD-APP-SDK-v${version}-lnx32.tgz";
+    sha256 = "99610737f21b2f035e0eac4c9e776446cc4378a614c7667de03a82904ab2d356";
+  } else
+    throw "System not supported";
+
+  bits = if stdenv.system == "x86_64-linux" then "64"
+         else "32";
+
+  arch = if stdenv.system == "x86_64-linux" then "x86_64"
+         else "x86";
+
+  # TODO: Add optional aparapi support
+  patches = [ ./01-remove-aparapi-samples.patch ];
+
+  patchFlags = "-p0";
+  buildInputs = [ makeWrapper perl mesa xorg.libX11 xorg.libXext xorg.libXaw xorg.libXi ];
+  propagatedBuildInputs = [ stdenv.gcc ];
+  NIX_LDFLAGS = "-lX11 -lXext -lXmu -lXi";
+  doCheck = false;
+
+  unpackPhase = ''
+    tar xvzf $src
+    tar xf AMD-APP-SDK-v${version}-RC-lnx${bits}.tgz
+    cd AMD-APP-SDK-v${version}-RC-lnx${bits}
+  '';
+
+  installPhase = ''
+    #Install SDK
+    mkdir -p $out
+    cp -r {docs,include} "$out/"
+    mkdir -p "$out/"{bin,lib,samples/opencl/bin}
+    cp -r "./bin/${arch}/clinfo" "$out/bin/clinfo"
+    cp -r "./lib/${arch}/"* "$out/lib/"
+    find ./samples/opencl/ -mindepth 1 -maxdepth 1 -type d -not -name bin -exec cp -r {} "$out/samples/opencl" \;
+    cp -r "./samples/opencl/bin/${arch}/"* "$out/samples/opencl/bin"
+
+    #Register ICD
+    mkdir -p "$out/etc/OpenCL/vendors"
+    echo "$out/lib/libamdocl${bits}.so" > "$out/etc/OpenCL/vendors/amd.icd"
+    # The OpenCL ICD specifications: http://www.khronos.org/registry/cl/extensions/khr/cl_khr_icd.txt
+
+    #Install includes
+    mkdir -p "$out/usr/include/"{CAL,OpenVideo}
+    install -m644 './include/OpenVideo/'{OVDecode.h,OVDecodeTypes.h} "$out/usr/include/OpenVideo/"
+
+    #Create wrappers
+    patchelf --set-interpreter "$(cat $NIX_GCC/nix-support/dynamic-linker)" $out/bin/clinfo
+    patchelf --set-rpath ${stdenv.gcc.gcc}/lib64:${stdenv.gcc.gcc}/lib $out/bin/clinfo
+    for f in $(find "$out/samples/opencl/bin/" -type f -not -name "*.*");
+    do
+      wrapProgram "$f" --prefix PATH ":" "${stdenv.gcc}/bin"
+    done
+
+    #Fix modes
+    find "$out/" -type f -exec chmod 644 {} \;
+    chmod -R 755 "$out/bin/"
+    find "$out/samples/opencl/bin/" -type f -name ".*" -exec chmod 755 {} \;
+    find "$out/samples/opencl/bin/" -type f -not -name "*.*" -exec chmod 755 {} \;
+  '';
+
+  meta = {
+    description = "AMD Accelerated Parallel Processing (APP) SDK, with OpenCL 1.2 support";
+    homepage = http://developer.amd.com/tools/heterogeneous-computing/amd-accelerated-parallel-processing-app-sdk/;
+    license = stdenv.lib.licenses.amd;
+    platforms = [ "i686-linux" "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/development/misc/amdapp-sdk/default.nix b/pkgs/development/misc/amdapp-sdk/default.nix
deleted file mode 100644
index f47a8983f017..000000000000
--- a/pkgs/development/misc/amdapp-sdk/default.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{ stdenv, fetchurl, makeWrapper, perl, mesa, xorg }:
-
-stdenv.mkDerivation rec {
-  version = "2.8";
-  name = "amdapp-sdk-${version}";
-
-  src = if stdenv.system == "x86_64-linux" then fetchurl {
-    url = "http://developer.amd.com/wordpress/media/2012/11/AMD-APP-SDK-v${version}-lnx64.tgz";
-    sha256 = "d9c120367225bb1cd21abbcf77cb0a69cfb4bb6932d0572990104c566aab9681";
-  } else if stdenv.system == "i686-linux" then fetchurl {
-    url = "http://developer.amd.com/wordpress/media/2012/11/AMD-APP-SDK-v${version}-lnx32.tgz";
-    sha256 = "99610737f21b2f035e0eac4c9e776446cc4378a614c7667de03a82904ab2d356";
-  } else
-    throw "System not supported";
-
-  bits = if stdenv.system == "x86_64-linux" then "64"
-         else "32";
-
-  arch = if stdenv.system == "x86_64-linux" then "x86_64"
-         else "x86";
-
-  # TODO: Add optional aparapi support
-  patches = [ ./01-remove-aparapi-samples.patch ];
-
-  patchFlags = "-p0";
-  buildInputs = [ makeWrapper perl mesa xorg.libX11 xorg.libXext xorg.libXaw xorg.libXi ];
-  NIX_LDFLAGS = "-lX11 -lXext -lXmu -lXi";
-  doCheck = false;
-
-  unpackPhase = ''
-    tar xvzf $src
-    tar xf AMD-APP-SDK-v${version}-RC-lnx${bits}.tgz
-    cd AMD-APP-SDK-v${version}-RC-lnx${bits}
-  '';
-
-  installPhase = ''
-    #Install SDK
-    mkdir -p $out
-    cp -r {docs,include} "$out/"
-    mkdir -p "$out/"{bin,lib,samples/opencl/bin}
-    cp -r "./bin/${arch}/clinfo" "$out/bin/clinfo"
-    cp -r "./lib/${arch}/"* "$out/lib/"
-    find ./samples/opencl/ -mindepth 1 -maxdepth 1 -type d -not -name bin -exec cp -r {} "$out/samples/opencl" \;
-    cp -r "./samples/opencl/bin/${arch}/"* "$out/samples/opencl/bin"
-
-    #Register ICD
-    mkdir -p "$out/etc/OpenCL/vendors"
-    echo "$out/lib/libamdocl${bits}.so" > "$out/etc/OpenCL/vendors/amd.icd"
-    # The OpenCL ICD specifications: http://www.khronos.org/registry/cl/extensions/khr/cl_khr_icd.txt
-
-    #Install includes
-    mkdir -p "$out/usr/include/"{CAL,OpenVideo}
-    install -m644 './include/OpenVideo/'{OVDecode.h,OVDecodeTypes.h} "$out/usr/include/OpenVideo/"
-
-    #Create wrappers
-    wrapProgram "$out/bin/clinfo" --prefix LD_LIBRARY_PATH ":" "$out/lib"
-
-    #Fix modes
-    find "$out/" -type f -exec chmod 644 {} \;
-    chmod -R 755 "$out/bin/"
-    find "$out/samples/opencl/bin" -type f -not -name "*.*" -exec chmod 755 {} \;
-  '';
-
-  meta = {
-    description = "AMD Accelerated Parallel Processing (APP) SDK, with OpenCL 1.2 support";
-    homepage = http://developer.amd.com/tools/heterogeneous-computing/amd-accelerated-parallel-processing-app-sdk/;
-    license = stdenv.lib.licenses.amd;
-    platforms = [ "i686-linux" "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5a8897c5cc21..f3ea6f48fbf9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3009,7 +3009,12 @@ let
       inherit fetchurl stdenv cabextract;
     });
 
-  amdappsdk = callPackage ../development/misc/amdapp-sdk { };
+  amdappsdk26 = callPackage ../development/misc/amdapp-sdk/2.6.nix { };
+  amdappsdk27 = callPackage ../development/misc/amdapp-sdk/2.7.nix { };
+  amdappsdk28 = callPackage ../development/misc/amdapp-sdk/2.8.nix { };
+
+  amdappsdk = amdappsdk28;
+
   amdadlsdk = callPackage ../development/misc/amdadl-sdk { };
 
 
@@ -6622,7 +6627,9 @@ let
     db4 = db48;
   };
 
-  cgminer = callPackage ../applications/misc/cgminer { };
+  cgminer = callPackage ../applications/misc/cgminer { 
+    amdappsdk = amdappsdk28;
+  };
 
   bitlbee = callPackage ../applications/networking/instant-messengers/bitlbee {
     # For some reason, TLS support is broken when using GnuTLS 3.0 (can't
