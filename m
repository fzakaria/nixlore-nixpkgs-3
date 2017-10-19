From: "Kevin Quick" <quick@sparq.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] modex: add modex analysis tool package
Date: Thu, 19 Oct 2017 07:32:37 +0000
Message-ID: <30571.patch.dbe3373d5388@nixpkgs.nixlore.dev>
In-Reply-To: <30571@nixpkgs.nixlore.dev>
References: <30571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30571/commits/dbe3373d5388a10d1c03736ee8e84e371e254534
X-GitHub-Login: kquick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/analysis/modex/default.nix          | 43 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/tools/analysis/modex/default.nix

diff --git a/pkgs/development/tools/analysis/modex/default.nix b/pkgs/development/tools/analysis/modex/default.nix
new file mode 100644
index 000000000000..d0ce9190981a
--- /dev/null
+++ b/pkgs/development/tools/analysis/modex/default.nix
@@ -0,0 +1,43 @@
+{ stdenv, fetchurl, bison, flex }:
+
+stdenv.mkDerivation rec {
+  version = "2.10";
+  name = "modex-${version}";
+
+  src = fetchurl {
+    url = "http://spinroot.com/modex/modex${version}.tar.gz";
+    sha256 = "1iz41w926jgx7b42cmfv7v3i4qwdldababqv60f54bisvrq7psws";
+  };
+
+  preConfigure = ''
+    substituteInPlace makefile --replace /usr/local/modex $out/share/modex
+    substituteInPlace makefile --replace /usr/local $out
+    substituteInPlace xtract.c --replace /usr/local $out/share
+    '';
+
+  sourceRoot = "Src2.10";
+
+  preInstall = ''
+    mkdir -p $out/bin
+    mkdir -p $out/share/modex/Examples
+    mkdir -p $out/share/modex/Manual
+    '';
+
+  postInstall = ''
+    install -m755 ../Scripts/verify $out/bin/
+    install -m644 ../Examples/* $out/share/modex/Examples/
+    install -m644 ../Manual/* $out/share/modex/Manual/
+    '';
+  
+  propagatedBuildInputs = [ ];
+
+  buildInputs = [ bison flex ];
+
+  meta = {
+    description = "Mechanical extraction of verification models from implementation level C code for spin.";
+    platforms = stdenv.lib.platforms.all;
+    license = stdenv.lib.licenses.free;
+    homepage = "http://spinroot.com/modex";
+    maintainers = [ stdenv.lib.maintainers.kquick ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 515698b1c12f..36106156fec8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7378,6 +7378,8 @@ with pkgs;
 
   moby = callPackage ../development/tools/misc/moby { };
 
+  modex = callPackage ../development/tools/analysis/modex { };
+
   msgpack-tools = callPackage ../development/tools/msgpack-tools { };
 
   msitools = callPackage ../development/tools/misc/msitools { };
