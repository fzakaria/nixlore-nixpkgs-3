From: "Brian McKenna" <brian@brianmckenna.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dcpj1100dw-cups: init at 1.0.5-0
Date: Mon, 04 Nov 2019 02:57:55 +0000
Message-ID: <72758.patch.42ac4864820e@nixpkgs.nixlore.dev>
In-Reply-To: <72758@nixpkgs.nixlore.dev>
References: <72758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72758/commits/42ac4864820e442189fa61e6f1e51c3111ca1286
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unlike past Brother drivers, this contains binaries which reference
absolute /opt paths. I could have added an rpath hack to override
syscalls like stat but I decided the driver should just run in a
simple FHS environment. Works great for me.
---
 pkgs/misc/cups/drivers/dcpj1100dw/default.nix | 47 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/misc/cups/drivers/dcpj1100dw/default.nix

diff --git a/pkgs/misc/cups/drivers/dcpj1100dw/default.nix b/pkgs/misc/cups/drivers/dcpj1100dw/default.nix
new file mode 100644
index 000000000000..008c47664c03
--- /dev/null
+++ b/pkgs/misc/cups/drivers/dcpj1100dw/default.nix
@@ -0,0 +1,47 @@
+{ pkgsi686Linux, stdenv, fetchurl, dpkg, makeWrapper }:
+
+let
+  pdrv = stdenv.mkDerivation rec {
+    name = "dcpj1100dwpdrv-${version}";
+    version = "1.0.5-0";
+    src = fetchurl {
+      url = "https://download.brother.com/welcome/dlf103809/dcpj1100dwpdrv-${version}.i386.deb";
+      sha256 = "0i34p0cfmv05w1y1f8fj88qjira094cyh7y5im22i1dg6002ib85";
+    };
+    nativeBuildInputs = [ dpkg ];
+    phases = [ "installPhase" ];
+    installPhase = "dpkg-deb -x $src $out";
+  };
+  fhsEnv = pkgsi686Linux.buildFHSUserEnv {
+    name = "dcpj1100dwpdrv-fhs-env";
+    targetPkgs = pkgs: [ pdrv pkgs.perl pkgs.file pkgs.which pkgs.ghostscript ];
+    extraBuildCommands = "ln -s ${pdrv}/opt $out/opt";
+    runScript = "/opt/brother/Printers/dcpj1100dw/lpd/filter_dcpj1100dw";
+  };
+in
+stdenv.mkDerivation rec {
+  name = "dcpj1100dw-cups-${version}";
+  version = "1.0.5-0";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  phases = [ "installPhase" ];
+
+  installPhase = ''
+    mkdir -p $out/share/cups/model
+    ln -s ${pdrv}/opt/brother/Printers/dcpj1100dw/cupswrapper/brother_dcpj1100dw_printer_en.ppd \
+      $out/share/cups/model/
+
+    makeWrapper ${fhsEnv}/bin/dcpj1100dwpdrv-fhs-env \
+      $out/lib/cups/filter/brother_lpdwrapper_dcpj1100dw
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = "http://www.brother.com/";
+    description = "Brother DCP-J1100DW combined print driver";
+    license = licenses.unfree;
+    platforms = [ "x86_64-linux" "i686-linux" ];
+    downloadPage = "https://support.brother.com/g/b/downloadlist.aspx?c=au&lang=en&prod=dcpj1100dw_eu_as&os=128";
+    maintainers = [ maintainers.puffnfresh ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 85270623a5d8..fe093de482d4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24730,6 +24730,8 @@ in
 
   canon-cups-ufr2 = callPackage ../misc/cups/drivers/canon { };
 
+  dcpj1100dw = callPackage ../misc/cups/drivers/dcpj1100dw { };
+
   hll2390dw-cups = callPackage ../misc/cups/drivers/hll2390dw-cups { };
 
   mfcj470dw-cupswrapper = callPackage ../misc/cups/drivers/mfcj470dwcupswrapper { };
