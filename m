From: "Zer0-" <Zer0-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: e1000e doesn't build for kernels newer than 3.14.58
Date: Thu, 21 Jan 2016 03:28:54 +0000
Message-ID: <12515.c173439816@nixpkgs.nixlore.dev>
In-Reply-To: <12515@nixpkgs.nixlore.dev>
References: <12515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12515#issuecomment-173439816
X-GitHub-Login: Zer0-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tried to update this derivation to build a newer version of e1000e. Below is my diff. However the results are the same: it fails and works for the same kernel versions.

```
diff --git a/pkgs/os-specific/linux/e1000e/default.nix b/pkgs/os-specific/linux/e1000e/default.nix
index db5f88b..2e3d104 100644
--- a/pkgs/os-specific/linux/e1000e/default.nix
+++ b/pkgs/os-specific/linux/e1000e/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl, kernel }:

 stdenv.mkDerivation {
-  name = "e1000e-2.5.4-${kernel.version}";
+  name = "e1000e-3.2.4.2-${kernel.version}";

   src = fetchurl {
-    url = "mirror://sourceforge/e1000/e1000e-2.5.4.tar.gz";
-    sha256 = "0bmihkc7y37jzwi996ryqblnyflyhhbimbnrnmlk419vxlzg1pzi";
+    url = "https://downloadmirror.intel.com/15817/eng/e1000e-3.2.4.2.tar.gz";
+    sha256 = "0g9435v6h5m0fpjn3c836acr56m1aq62nj9xd43qi4sx7y8ys830";
   };

   configurePhase = ''
@@ -15,6 +15,12 @@ stdenv.mkDerivation {
     export makeFlags="BUILD_KERNEL=$kernel_version"
   '';

+  buildPhase = ''
+    gcc -v
+    echo "make $makeFlags CFLAGS=-Wno-error"
+    make $makeFlags CFLAGS=-Wno-error
+  '';
+
   installPhase = ''
     install -v -D -m 644 e1000e.ko "$out/lib/modules/$kernel_version/kernel/drivers/net/e1000e/e1000e.ko"
   '';
@@ -25,7 +31,7 @@ stdenv.mkDerivation {

   meta = {
     description = "Linux kernel drivers for Intel Ethernet adapters and LOMs (LAN On Motherboard)";
-    homepage = "http://e1000.sf.net/";
+    homepage = "https://downloadcenter.intel.com/download/15817/Network-Adapter-Driver-for-PCI-E-Gigabit-Network-Connections-under-Linux-";
     license = stdenv.lib.licenses.gpl2;
   };
 }

```
