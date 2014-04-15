From: "Alexander Kjeldaas" <ak@formalprivacy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/40] Remove dates from kernel 3.10.35
Date: Tue, 15 Apr 2014 14:02:22 +0000
Message-ID: <2281.patch.2919ceee0e88@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281/commits/2919ceee0e88e105566a4dfed080b914f8263182
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/kernel/linux-3-10-35-no-dates.patch | 52 +++++++++++++++++++
 pkgs/os-specific/linux/kernel/linux-3.10.nix  | 11 +++-
 2 files changed, 62 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/os-specific/linux/kernel/linux-3-10-35-no-dates.patch

diff --git a/pkgs/os-specific/linux/kernel/linux-3-10-35-no-dates.patch b/pkgs/os-specific/linux/kernel/linux-3-10-35-no-dates.patch
new file mode 100644
index 000000000000..34cc454a4c2f
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/linux-3-10-35-no-dates.patch
@@ -0,0 +1,52 @@
+diff -ur linux-3.10.35.orig/drivers/mtd/nand/denali_pci.c linux-3.10.35/drivers/mtd/nand/denali_pci.c
+--- linux-3.10.35.orig/drivers/mtd/nand/denali_pci.c	2014-03-31 18:58:38.000000000 +0200
++++ linux-3.10.35/drivers/mtd/nand/denali_pci.c	2014-04-09 13:11:10.424424289 +0200
+@@ -132,7 +132,7 @@
+ 
+ static int denali_init_pci(void)
+ {
+-	pr_info("Spectra MTD driver built on %s @ %s\n", __DATE__, __TIME__);
++	pr_info("Spectra MTD driver\n");
+ 	return pci_register_driver(&denali_pci_driver);
+ }
+ module_init(denali_init_pci);
+diff -ur linux-3.10.35.orig/drivers/staging/csr/drv.c linux-3.10.35/drivers/staging/csr/drv.c
+--- linux-3.10.35.orig/drivers/staging/csr/drv.c	2014-03-31 18:58:38.000000000 +0200
++++ linux-3.10.35/drivers/staging/csr/drv.c	2014-04-09 13:15:25.923936184 +0200
+@@ -2104,9 +2104,8 @@
+ {
+     int r;
+ 
+-    printk("UniFi SDIO Driver: %s %s %s\n",
+-            CSR_WIFI_VERSION,
+-           __DATE__, __TIME__);
++    printk("UniFi SDIO Driver: %s\n",
++            CSR_WIFI_VERSION);
+ 
+ #ifdef CSR_SME_USERSPACE
+ #ifdef CSR_SUPPORT_WEXT
+diff -ur linux-3.10.35.orig/drivers/staging/csr/io.c linux-3.10.35/drivers/staging/csr/io.c
+--- linux-3.10.35.orig/drivers/staging/csr/io.c	2014-03-31 18:58:38.000000000 +0200
++++ linux-3.10.35/drivers/staging/csr/io.c	2014-04-09 13:15:45.603976856 +0200
+@@ -878,8 +878,8 @@
+ 	if (!priv)
+ 		return 0;
+ 
+-	seq_printf(m, "UniFi SDIO Driver: %s %s %s\n",
+-		   CSR_WIFI_VERSION, __DATE__, __TIME__);
++	seq_printf(m, "UniFi SDIO Driver: %s\n",
++		   CSR_WIFI_VERSION);
+ #ifdef CSR_SME_USERSPACE
+ 	seq_puts(m, "SME: CSR userspace ");
+ #ifdef CSR_SUPPORT_WEXT
+diff -ur linux-3.10.35.orig/drivers/staging/rts5139/rts51x_scsi.c linux-3.10.35/drivers/staging/rts5139/rts51x_scsi.c
+--- linux-3.10.35.orig/drivers/staging/rts5139/rts51x_scsi.c	2014-03-31 18:58:38.000000000 +0200
++++ linux-3.10.35/drivers/staging/rts5139/rts51x_scsi.c	2014-04-09 13:14:21.906550886 +0200
+@@ -1985,7 +1985,6 @@
+ 	SPRINTF("       Vendor: Realtek Corp.\n");
+ 	SPRINTF("      Product: RTS51xx USB Card Reader\n");
+ 	SPRINTF("      Version: %s\n", DRIVER_VERSION);
+-	SPRINTF("        Build: %s\n", __TIME__);
+ 	return 0;
+ }
+ 
diff --git a/pkgs/os-specific/linux/kernel/linux-3.10.nix b/pkgs/os-specific/linux/kernel/linux-3.10.nix
index 8fa684e407cf..65d74fcbf1bd 100644
--- a/pkgs/os-specific/linux/kernel/linux-3.10.nix
+++ b/pkgs/os-specific/linux/kernel/linux-3.10.nix
@@ -1,4 +1,11 @@
-{ stdenv, fetchurl, ... } @ args:
+{ stdenv, fetchurl, kernelPatches ? [], ... } @ args:
+
+let
+  patches = kernelPatches ++
+   [{ name = "remove-driver-compilation-dates";
+      patch = ./linux-3-10-35-no-dates.patch;
+    }];
+in
 
 import ./generic.nix (args // rec {
   version = "3.10.53";
@@ -9,6 +16,8 @@ import ./generic.nix (args // rec {
     sha256 = "1sxa6ppgpy9fgj4lyj8d53y309v6r5nmifbrcf5pqs6l944frhq6";
   };
 
+  kernelPatches = patches;
+
   features.iwlwifi = true;
   features.efiBootStub = true;
   features.needsCifsUtils = true;
