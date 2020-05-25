From: "Benjamin Saunders" <ben.e.saunders@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-gpa: init at 20.1.1585397060
Date: Mon, 25 May 2020 03:41:28 +0000
Message-ID: <88851.patch.94a743d3e0ea@nixpkgs.nixlore.dev>
In-Reply-To: <88851@nixpkgs.nixlore.dev>
References: <88851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88851/commits/94a743d3e0ea4ae672a8fa5d37b5f0d032e92c64
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/intel-gpa/default.nix | 54 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/tools/intel-gpa/default.nix

diff --git a/pkgs/development/tools/intel-gpa/default.nix b/pkgs/development/tools/intel-gpa/default.nix
new file mode 100644
index 000000000000..cefbaba493ef
--- /dev/null
+++ b/pkgs/development/tools/intel-gpa/default.nix
@@ -0,0 +1,54 @@
+{stdenv, fetchurl, dpkg, bash, glibc, libglvnd, zlib, glib, xorg, libxkbcommon, fontconfig, freetype, dbus}:
+
+let
+  rpath = stdenv.lib.makeLibraryPath [
+    zlib libglvnd glib dbus fontconfig freetype
+    xorg.libX11 xorg.libxcb xorg.libXrender xorg.libXext libxkbcommon
+  ] + ":${stdenv.cc.cc.lib}/lib";
+in stdenv.mkDerivation rec {
+  pname = "intel-gpa";
+  version = "20.1.1585397060";
+
+  src = fetchurl {
+    url = "https://software.intel.com/sites/products/gpa/downloads/linux/gpa_${version}_release_m64_deb_install.sh";
+    sha256 ="0w56w0l7n63qp4jq65ij41nhdlvxil2n2yg4gisw71yhshlw81fm";
+  };
+
+  unpackPhase = ''
+    LINE_NUMBER=$(grep --text --line-number '^PAYLOAD:$' $src | cut -d ':' -f 1)
+    tail -n +$((LINE_NUMBER + 1)) $src | ${dpkg}/bin/dpkg-deb -x - .
+  '';
+
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p "$out/bin"
+    mv opt "$out"
+    mv usr/share "$out"
+    ln -s "$out/opt/intel/gpa/FrameAnalyzer" "$out/bin/gpa-frame-analyzer"
+    ln -s "$out/opt/intel/gpa/SystemAnalyzer" "$out/bin/gpa-system-analyzer"
+    ln -s "$out/opt/intel/gpa/gpa_console_client" "$out/bin/gpa-console-client"
+    ln -s "$out/opt/intel/gpa/TraceAnalyzer" "$out/bin/gpa-trace-analyzer"
+    ln -s "$out/opt/intel/gpa/GpaMonitor" "$out/bin/gpa-monitor"
+  '';
+
+  preFixup = ''
+    substituteInPlace "$out/opt/intel/gpa/FrameAnalyzer.sh" --replace '#!/bin/sh' '#!${bash}/bin/sh'
+    rpath="${rpath}:$out/opt/intel/gpa/python3/lib:$out/opt/intel/gpa"
+    for binary in GpaMonitor GpaRemotePlayer GpaServer GpaPlayer FrameAnalyzer SystemAnalyzer gpa_console_client TraceAnalyzer; do
+        patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "$out/opt/intel/gpa/$binary"
+        patchelf --set-rpath "$rpath" "$out/opt/intel/gpa/$binary"
+    done
+    find $out -type f \( -name '*.so' -or -name '*.so.*' \) | while read lib; do
+        patchelf --set-rpath "$rpath" "$lib"
+    done
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Intel Graphics Performance Analyzers";
+    homepage = "https://software.intel.com/content/www/us/en/develop/tools/graphics-performance-analyzers.html";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ ralith ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 645f034877c7..77678867094f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16675,6 +16675,8 @@ in
 
   intel-compute-runtime = callPackage ../os-specific/linux/intel-compute-runtime { };
 
+  intel-gpa = callPackage ../development/tools/intel-gpa { };
+
   intel-ocl = callPackage ../os-specific/linux/intel-ocl { };
 
   iomelt = callPackage ../os-specific/linux/iomelt { };
