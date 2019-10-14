From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] virtualbox: add patch to allow overriding vboxExtpackDir from VBOX_EXTPACK_DIR
Date: Mon, 14 Oct 2019 14:32:51 +0000
Message-ID: <71127.patch.9987965c3016@nixpkgs.nixlore.dev>
In-Reply-To: <71127@nixpkgs.nixlore.dev>
References: <71127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71127/commits/9987965c30162e1fb935cb3f1a530e6e4046ceab
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...pl-read-vboxExtpackDir-from-VBOX_EXT.patch | 32 +++++++++++++++++++
 .../virtualization/virtualbox/default.nix     |  1 +
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/applications/virtualization/virtualbox/0001-ExtPackManagerImpl-read-vboxExtpackDir-from-VBOX_EXT.patch

diff --git a/pkgs/applications/virtualization/virtualbox/0001-ExtPackManagerImpl-read-vboxExtpackDir-from-VBOX_EXT.patch b/pkgs/applications/virtualization/virtualbox/0001-ExtPackManagerImpl-read-vboxExtpackDir-from-VBOX_EXT.patch
new file mode 100644
index 000000000000..1898bbea80f5
--- /dev/null
+++ b/pkgs/applications/virtualization/virtualbox/0001-ExtPackManagerImpl-read-vboxExtpackDir-from-VBOX_EXT.patch
@@ -0,0 +1,32 @@
+From 568f46e8b1667ae7e3bd46714a050b238b7255fe Mon Sep 17 00:00:00 2001
+From: Florian Klink <flokli@flokli.de>
+Date: Sat, 27 Oct 2018 18:07:59 +0100
+Subject: [PATCH] ExtPackManagerImpl: read vboxExtpackDir from VBOX_EXTPACK_DIR
+ if set
+
+---
+ src/VBox/Main/src-all/ExtPackManagerImpl.cpp | 8 +++++++-
+ 1 file changed, 7 insertions(+), 1 deletion(-)
+
+diff --git a/src/VBox/Main/src-all/ExtPackManagerImpl.cpp b/src/VBox/Main/src-all/ExtPackManagerImpl.cpp
+index 739efc34b9..6179ac6bab 100644
+--- a/src/VBox/Main/src-all/ExtPackManagerImpl.cpp
++++ b/src/VBox/Main/src-all/ExtPackManagerImpl.cpp
+@@ -2094,7 +2094,13 @@ HRESULT ExtPackManager::initExtPackManager(VirtualBox *a_pVirtualBox, VBOXEXTPAC
+     char szBaseDir[RTPATH_MAX];
+     int rc = RTPathAppPrivateArchTop(szBaseDir, sizeof(szBaseDir));
+     AssertLogRelRCReturn(rc, E_FAIL);
+-    rc = RTPathAppend(szBaseDir, sizeof(szBaseDir), VBOX_EXTPACK_INSTALL_DIR);
++    const char* vboxExtpackDir = getenv("VBOX_EXTPACK_DIR");
++    if(vboxExtpackDir == NULL) {
++        rc = RTPathAppend(szBaseDir, sizeof(szBaseDir), VBOX_EXTPACK_INSTALL_DIR);
++    }
++    else {
++        rc = vboxExtpackDir;
++    }
+     AssertLogRelRCReturn(rc, E_FAIL);
+ 
+     char szCertificatDir[RTPATH_MAX];
+-- 
+2.18.1
+
diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index addcf125e27e..980fd4e62561 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -95,6 +95,7 @@ in stdenv.mkDerivation {
     # Kernel 5.3 fix, should be fixed with VirtualBox 6.0.14
     # https://www.virtualbox.org/ticket/18911
     ./kernel-5.3-fix.patch
+    ./0001-ExtPackManagerImpl-read-vboxExtpackDir-from-VBOX_EXT.patch
   ];
 
   postPatch = ''
