From: "Tim Engler" <engler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] efitools: init at v1.8.1
Date: Sun, 06 Jan 2019 10:24:55 +0000
Message-ID: <53489.patch.9e89b15cd1c9@nixpkgs.nixlore.dev>
In-Reply-To: <53489@nixpkgs.nixlore.dev>
References: <53489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53489/commits/9e89b15cd1c922ce15888df5888d469b848c5a64
X-GitHub-Login: redfish64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/efitools/default.nix | 28 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/tools/system/efitools/default.nix

diff --git a/pkgs/tools/system/efitools/default.nix b/pkgs/tools/system/efitools/default.nix
new file mode 100644
index 000000000000..38c654294d05
--- /dev/null
+++ b/pkgs/tools/system/efitools/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, gnu-efi, sbsigntool, openssl, perl, perlPackages, help2man, fetchgit}:
+
+stdenv.mkDerivation {
+  name = "efitools";
+  buildInputs = [ gnu-efi sbsigntool openssl perl perlPackages.FileSlurp help2man];
+
+  preConfigure = ''
+    sed -i 's@-I/usr/include/efi@-I${gnu-efi}/include/efi@g' Make.rules
+    sed -i 's@^CRTPATHS\s*=.*$@CRTPATHS=${gnu-efi}/lib@' Make.rules
+    sed -i "s@\$(DESTDIR)/usr@$out@" Make.rules
+    sed -i "s@\$(DESTDIR)/usr@$out@" Make.rules
+    sed -i 's,#!/usr/bin/env perl,#!${perl}/bin/perl,g' xxdi.pl
+  '';
+
+  src = fetchgit {
+    url = https://git.kernel.org/pub/scm/linux/kernel/git/jejb/efitools.git;
+    rev = "v1.8.1";
+    sha256 = "1ssx0bw5adb8ja5hszkbi1c9v9hgzhhnwcysbv9g9lgr70459gz6";
+  };
+  
+  meta = with stdenv.lib; {
+    description = "Useful tools for manipulating UEFI secure boot platforms";
+    homepage = https://git.kernel.org/pub/scm/linux/kernel/git/jejb/efitools.git/about/;
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ redfish64 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6815da9c3fe5..5a0e4100cadc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2467,6 +2467,8 @@ in
 
   efibootmgr = callPackage ../tools/system/efibootmgr { };
 
+  efitools = callPackage ../tools/system/efitools { };
+  
   efivar = callPackage ../tools/system/efivar { };
 
   evemu = callPackage ../tools/system/evemu { };
