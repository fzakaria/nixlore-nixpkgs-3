From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nettools,net-tools: migrate to by-name
Date: Sat, 19 Dec 2026 18:08:18 +0000
Message-ID: <604746.patch.c568197a93d8@nixpkgs.nixlore.dev>
In-Reply-To: <604746@nixpkgs.nixlore.dev>
References: <604746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604746/commits/c568197a93d8c8d40e8b432d82a3bf36bc2ae210
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/net-tools/package.nix        | 12 +++
 pkgs/by-name/ne/nettools/config.h            | 79 ++++++++++++++++++++
 pkgs/by-name/ne/nettools/package.nix         | 57 ++++++++++++++
 pkgs/os-specific/linux/net-tools/config.h    | 79 --------------------
 pkgs/os-specific/linux/net-tools/default.nix | 57 --------------
 pkgs/top-level/aliases.nix                   |  1 -
 pkgs/top-level/all-packages.nix              |  8 --
 7 files changed, 148 insertions(+), 145 deletions(-)
 create mode 100644 pkgs/by-name/ne/net-tools/package.nix
 create mode 100644 pkgs/by-name/ne/nettools/config.h
 create mode 100644 pkgs/by-name/ne/nettools/package.nix
 delete mode 100644 pkgs/os-specific/linux/net-tools/config.h
 delete mode 100644 pkgs/os-specific/linux/net-tools/default.nix

diff --git a/pkgs/by-name/ne/net-tools/package.nix b/pkgs/by-name/ne/net-tools/package.nix
new file mode 100644
index 000000000000..395751331e4f
--- /dev/null
+++ b/pkgs/by-name/ne/net-tools/package.nix
@@ -0,0 +1,12 @@
+{
+  stdenv,
+  nettools,
+  unixtools,
+}:
+
+# some platforms refer back to this from unixtools, so this is needed to
+# break the cycle
+if stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isCygwin then
+  nettools
+else
+  unixtools.net-tools
diff --git a/pkgs/by-name/ne/nettools/config.h b/pkgs/by-name/ne/nettools/config.h
new file mode 100644
index 000000000000..dedaac6247d0
--- /dev/null
+++ b/pkgs/by-name/ne/nettools/config.h
@@ -0,0 +1,79 @@
+/*
+* config.h	Automatically generated configuration includefile
+*
+* NET-TOOLS	A collection of programs that form the base set of the
+*		NET-3 Networking Distribution for the LINUX operating
+*		system.
+*
+*		DO  NOT  EDIT  DIRECTLY
+*
+*/
+
+/* 
+ * 
+ * Internationalization
+ * 
+ * The net-tools package has currently been translated to French,
+ * German and Brazilian Portugese.  Other translations are, of
+ * course, welcome.  Answer `n' here if you have no support for
+ * internationalization on your system.
+ * 
+ */
+#define I18N 0
+
+/* 
+ * 
+ * Protocol Families.
+ * 
+ */
+#define HAVE_AFUNIX 1
+#define HAVE_AFINET 1
+#define HAVE_AFINET6 1
+#define HAVE_AFIPX 1
+#define HAVE_AFATALK 1
+#define HAVE_AFAX25 0
+#define HAVE_AFNETROM 1
+#define HAVE_AFROSE 0
+#define HAVE_AFX25 0
+#define HAVE_AFECONET 0
+#define HAVE_AFDECnet 0
+#define HAVE_AFASH 0
+#define HAVE_AFBLUETOOTH 0
+
+/* 
+ * 
+ * Device Hardware types.
+ * 
+ */
+#define HAVE_HWETHER 1
+#define HAVE_HWARC 1
+#define HAVE_HWSLIP 1
+#define HAVE_HWPPP 1
+#define HAVE_HWTUNNEL 1
+#define HAVE_HWSTRIP 0
+#define HAVE_HWTR 0
+#define HAVE_HWAX25 0
+#define HAVE_HWROSE 0
+#define HAVE_HWNETROM 1
+#define HAVE_HWX25 0
+#define HAVE_HWFR 1
+#define HAVE_HWSIT 1
+#define HAVE_HWFDDI 0
+#define HAVE_HWHIPPI 0
+#define HAVE_HWASH 0
+#define HAVE_HWHDLCLAPB 0
+#define HAVE_HWIRDA 1
+#define HAVE_HWEC 0
+#define HAVE_HWEC 0
+#define HAVE_HWEUI64 1
+#define HAVE_HWIB 1
+
+/* 
+ * 
+ * Other Features.
+ * 
+ */
+#define HAVE_FW_MASQUERADE 0
+#define HAVE_IP_TOOLS 0
+#define HAVE_MII 0
+#define HAVE_SELINUX 0
diff --git a/pkgs/by-name/ne/nettools/package.nix b/pkgs/by-name/ne/nettools/package.nix
new file mode 100644
index 000000000000..719014c1a04c
--- /dev/null
+++ b/pkgs/by-name/ne/nettools/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "net-tools";
+  version = "2.10";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/net-tools/net-tools-${finalAttrs.version}.tar.xz";
+    hash = "sha256-smJDWlJB6Jv6UcPKvVEzdTlS96e3uT8y4Iy52W9YDWk=";
+  };
+
+  patches = [
+    (fetchpatch {
+      name = "CVE-2025-46836.patch";
+      url = "https://github.com/ecki/net-tools/commit/7a8f42fb20013a1493d8cae1c43436f85e656f2d.patch";
+      hash = "sha256-2R9giETNN3e2t1DPQj0kb4uYCXpkBxnF8grWIBLM7s0=";
+    })
+  ];
+
+  preBuild = ''
+    cp ${./config.h} config.h
+  '';
+
+  makeFlags = [
+    "CC=${stdenv.cc.targetPrefix}cc"
+    "AR=${stdenv.cc.targetPrefix}ar"
+    "BASEDIR=$(out)"
+    # multiple-outputs.sh will move these manpages to $man automatically
+    "mandir=/share/man"
+    "HAVE_ARP_TOOLS=1"
+    "HAVE_PLIP_TOOLS=1"
+    "HAVE_SERIAL_TOOLS=1"
+    "HAVE_HOSTNAME_TOOLS=1"
+    "HAVE_HOSTNAME_SYMLINKS=1"
+    "HAVE_MII=1"
+  ];
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  strictDeps = true;
+
+  __structuredAttrs = true;
+
+  meta = {
+    homepage = "http://net-tools.sourceforge.net/";
+    description = "Set of tools for controlling the network subsystem in Linux";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/os-specific/linux/net-tools/config.h b/pkgs/os-specific/linux/net-tools/config.h
deleted file mode 100644
index dedaac6247d0..000000000000
--- a/pkgs/os-specific/linux/net-tools/config.h
+++ /dev/null
@@ -1,79 +0,0 @@
-/*
-* config.h	Automatically generated configuration includefile
-*
-* NET-TOOLS	A collection of programs that form the base set of the
-*		NET-3 Networking Distribution for the LINUX operating
-*		system.
-*
-*		DO  NOT  EDIT  DIRECTLY
-*
-*/
-
-/* 
- * 
- * Internationalization
- * 
- * The net-tools package has currently been translated to French,
- * German and Brazilian Portugese.  Other translations are, of
- * course, welcome.  Answer `n' here if you have no support for
- * internationalization on your system.
- * 
- */
-#define I18N 0
-
-/* 
- * 
- * Protocol Families.
- * 
- */
-#define HAVE_AFUNIX 1
-#define HAVE_AFINET 1
-#define HAVE_AFINET6 1
-#define HAVE_AFIPX 1
-#define HAVE_AFATALK 1
-#define HAVE_AFAX25 0
-#define HAVE_AFNETROM 1
-#define HAVE_AFROSE 0
-#define HAVE_AFX25 0
-#define HAVE_AFECONET 0
-#define HAVE_AFDECnet 0
-#define HAVE_AFASH 0
-#define HAVE_AFBLUETOOTH 0
-
-/* 
- * 
- * Device Hardware types.
- * 
- */
-#define HAVE_HWETHER 1
-#define HAVE_HWARC 1
-#define HAVE_HWSLIP 1
-#define HAVE_HWPPP 1
-#define HAVE_HWTUNNEL 1
-#define HAVE_HWSTRIP 0
-#define HAVE_HWTR 0
-#define HAVE_HWAX25 0
-#define HAVE_HWROSE 0
-#define HAVE_HWNETROM 1
-#define HAVE_HWX25 0
-#define HAVE_HWFR 1
-#define HAVE_HWSIT 1
-#define HAVE_HWFDDI 0
-#define HAVE_HWHIPPI 0
-#define HAVE_HWASH 0
-#define HAVE_HWHDLCLAPB 0
-#define HAVE_HWIRDA 1
-#define HAVE_HWEC 0
-#define HAVE_HWEC 0
-#define HAVE_HWEUI64 1
-#define HAVE_HWIB 1
-
-/* 
- * 
- * Other Features.
- * 
- */
-#define HAVE_FW_MASQUERADE 0
-#define HAVE_IP_TOOLS 0
-#define HAVE_MII 0
-#define HAVE_SELINUX 0
diff --git a/pkgs/os-specific/linux/net-tools/default.nix b/pkgs/os-specific/linux/net-tools/default.nix
deleted file mode 100644
index 719014c1a04c..000000000000
--- a/pkgs/os-specific/linux/net-tools/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "net-tools";
-  version = "2.10";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/net-tools/net-tools-${finalAttrs.version}.tar.xz";
-    hash = "sha256-smJDWlJB6Jv6UcPKvVEzdTlS96e3uT8y4Iy52W9YDWk=";
-  };
-
-  patches = [
-    (fetchpatch {
-      name = "CVE-2025-46836.patch";
-      url = "https://github.com/ecki/net-tools/commit/7a8f42fb20013a1493d8cae1c43436f85e656f2d.patch";
-      hash = "sha256-2R9giETNN3e2t1DPQj0kb4uYCXpkBxnF8grWIBLM7s0=";
-    })
-  ];
-
-  preBuild = ''
-    cp ${./config.h} config.h
-  '';
-
-  makeFlags = [
-    "CC=${stdenv.cc.targetPrefix}cc"
-    "AR=${stdenv.cc.targetPrefix}ar"
-    "BASEDIR=$(out)"
-    # multiple-outputs.sh will move these manpages to $man automatically
-    "mandir=/share/man"
-    "HAVE_ARP_TOOLS=1"
-    "HAVE_PLIP_TOOLS=1"
-    "HAVE_SERIAL_TOOLS=1"
-    "HAVE_HOSTNAME_TOOLS=1"
-    "HAVE_HOSTNAME_SYMLINKS=1"
-    "HAVE_MII=1"
-  ];
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  strictDeps = true;
-
-  __structuredAttrs = true;
-
-  meta = {
-    homepage = "http://net-tools.sourceforge.net/";
-    description = "Set of tools for controlling the network subsystem in Linux";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 48ba5173466a..6c4d0f2fa242 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2017,7 +2017,6 @@ mapAliases {
   netsurf.libutf8proc = throw "'netsurf.libutf8proc' has been renamed to/replaced by 'libutf8proc'"; # Converted to throw 2025-10-27
   netsurf.libwapcaplet = throw "'netsurf.libwapcaplet' has been renamed to/replaced by 'libwapcaplet'"; # Converted to throw 2025-10-27
   netsurf.nsgenbind = throw "'netsurf.nsgenbind' has been renamed to/replaced by 'nsgenbind'"; # Converted to throw 2025-10-27
-  nettools = net-tools; # Added 2025-06-11
   networkmanager-fortisslvpn = throw "'networkmanager-fortisslvpn' has been removed as insecure and archived upstream. Migrate to 'networkmanager-openconnect'"; # Added 2026-09-20
   networkmanager-vpnc = throw "'networkmanager-vpnc' has been removed as insecure and archived upstream. Migrate to 'networkmanager-libreswan'"; # Added 2026-09-20
   networkmanager_strongswan = networkmanager-strongswan; # Added 2025-06-29
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 399c3cb87b32..be2f4db03fb0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7117,14 +7117,6 @@ with pkgs;
 
   nushellPlugins = recurseIntoAttrs (callPackage ../by-name/nu/nushell/plugins { });
 
-  net-tools =
-    # some platforms refer back to this from unixtools, so this is needed to
-    # break the cycle
-    if stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isCygwin then
-      callPackage ../os-specific/linux/net-tools { }
-    else
-      unixtools.net-tools;
-
   open-vm-tools-headless = open-vm-tools.override { withX = false; };
 
   # pam_bioapi ( see http://www.thinkwiki.org/wiki/How_to_enable_the_fingerprint_reader )
