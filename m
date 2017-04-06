From: "Martin Potier" <mpo.framacode@marvid.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cups-toshiba-estudio: init at 7.51
Date: Thu, 06 Apr 2017 12:46:12 +0000
Message-ID: <24676.patch.075f1535469f@nixpkgs.nixlore.dev>
In-Reply-To: <24676@nixpkgs.nixlore.dev>
References: <24676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24676/commits/075f1535469f0c4f8cae6c5734f032afd1df1a4d
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                        |  1 +
 pkgs/misc/cups/drivers/estudio/default.nix | 78 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 +
 3 files changed, 81 insertions(+)
 create mode 100644 pkgs/misc/cups/drivers/estudio/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 776b87c80f7a..d1d47062caa0 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -243,6 +243,7 @@
   jonafato = "Jon Banafato <jon@jonafato.com>";
   jpbernardy = "Jean-Philippe Bernardy <jeanphilippe.bernardy@gmail.com>";
   jpierre03 = "Jean-Pierre PRUNARET <nix@prunetwork.fr>";
+  jpotier = "Martin Potier <jpo.contributes.to.nixos@marvid.fr>";
   jraygauthier = "Raymond Gauthier <jraygauthier@gmail.com>";
   juliendehos = "Julien Dehos <dehos@lisic.univ-littoral.fr>";
   jwiegley = "John Wiegley <johnw@newartisans.com>";
diff --git a/pkgs/misc/cups/drivers/estudio/default.nix b/pkgs/misc/cups/drivers/estudio/default.nix
new file mode 100644
index 000000000000..e4a4a63388e4
--- /dev/null
+++ b/pkgs/misc/cups/drivers/estudio/default.nix
@@ -0,0 +1,78 @@
+{ stdenv, fetchurl, perl }:
+
+# Driver suitable for the following printers:
+# TOSHIBA e-STUDIO2000AC
+# TOSHIBA e-STUDIO2005AC
+# TOSHIBA e-STUDIO2040C
+# TOSHIBA e-STUDIO2050C
+# TOSHIBA e-STUDIO2055C
+# TOSHIBA e-STUDIO2500AC
+# TOSHIBA e-STUDIO2505AC
+# TOSHIBA e-STUDIO2540C
+# TOSHIBA e-STUDIO2550C
+# TOSHIBA e-STUDIO2555C
+# TOSHIBA e-STUDIO287CS
+# TOSHIBA e-STUDIO3005AC
+# TOSHIBA e-STUDIO3040C
+# TOSHIBA e-STUDIO3055C
+# TOSHIBA e-STUDIO347CS
+# TOSHIBA e-STUDIO3505AC
+# TOSHIBA e-STUDIO3540C
+# TOSHIBA e-STUDIO3555C
+# TOSHIBA e-STUDIO407CS
+# TOSHIBA e-STUDIO4505AC
+# TOSHIBA e-STUDIO4540C
+# TOSHIBA e-STUDIO4555C
+# TOSHIBA e-STUDIO5005AC
+# TOSHIBA e-STUDIO5055C
+# TOSHIBA e-STUDIO5506AC
+# TOSHIBA e-STUDIO5540C
+# TOSHIBA e-STUDIO5560C
+# TOSHIBA e-STUDIO6506AC
+# TOSHIBA e-STUDIO6540C
+# TOSHIBA e-STUDIO6550C
+# TOSHIBA e-STUDIO6560C
+# TOSHIBA e-STUDIO6570C
+# TOSHIBA e-STUDIO7506AC
+
+stdenv.mkDerivation {
+  name = "cups-toshiba-estudio";
+  version = "7.51";
+
+  src = fetchurl {
+    url = http://business.toshiba.com/downloads/KB/f1Ulds/14079/TOSHIBA_ColorMFP_CUPS.tar;
+    sha256 = "3741bb79723495da5cb5a3971ae8c6042b6c71a6264af8f25aecf721f1f0752f";
+  };
+
+  buildInputs = [ perl ];
+
+  phases = [ "unpackPhase"
+             "preInstall"
+             "installPhase" ];
+
+  preInstall = ''
+    ls
+    patchShebangs lib/
+    head lib/cups/filter/est6550_Authentication
+
+    gunzip                share/cups/model/Toshiba/TOSHIBA_ColorMFP_CUPS.gz
+    sed -i "s+/usr+$out+" share/cups/model/Toshiba/TOSHIBA_ColorMFP_CUPS
+    gzip                  share/cups/model/Toshiba/TOSHIBA_ColorMFP_CUPS
+  '';
+
+  installPhase = ''
+    mkdir -p $out/lib/cups/filter
+    mkdir -p $out/share/cups/model/Toshiba
+    cp {.,$out}/lib/cups/filter/est6550_Authentication
+    chmod 755 $out/lib/cups/filter/est6550_Authentication
+    cp {.,$out}/share/cups/model/Toshiba/TOSHIBA_ColorMFP_CUPS.gz
+    chmod 755 $out/share/cups/model/Toshiba/TOSHIBA_ColorMFP_CUPS.gz
+  '';
+
+  meta = {
+    description = "Printer only driver for the Toshiba e-STUDIO class of printers";
+    homepage = https://www.toshiba-business.com.au/support/drivers;
+    license = stdenv.lib.licenses.unfree;
+    maintainers = with stdenv.lib.maintainers; [ jpotier ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c9a492a5c596..e55a22a05797 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17768,6 +17768,8 @@ with pkgs;
 
   cups-dymo = callPackage ../misc/cups/drivers/dymo {};
 
+  cups-toshiba-estudio = callPackage ../misc/cups/drivers/estudio {};
+
   crashplan = callPackage ../applications/backup/crashplan { };
 
   colort = callPackage ../applications/misc/colort { };
