From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplip broken on 16.09
Date: Sun, 23 Oct 2016 09:13:02 +0000
Message-ID: <19469.c255577469@nixpkgs.nixlore.dev>
In-Reply-To: <19469@nixpkgs.nixlore.dev>
References: <19469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19469#issuecomment-255577469
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ericsagnes 

does the following work for you?

``` patch
diff --git a/pkgs/misc/drivers/hplip/default.nix b/pkgs/misc/drivers/hplip/default.nix
index bf0af6b..e718b43 100644
--- a/pkgs/misc/drivers/hplip/default.nix
+++ b/pkgs/misc/drivers/hplip/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, substituteAll
 , pkgconfig
-, cups, zlib, libjpeg, libusb1, pythonPackages, sane-backends, dbus, usbutils
+, cups, zlib, libjpeg, libusb1, python3Packages, sane-backends, dbus, usbutils
 , net_snmp, openssl, polkit
 , bash, coreutils, utillinux
 , qtSupport ? true, qt4
@@ -10,16 +10,16 @@
 let

   name = "hplip-${version}";
-  version = "3.16.5";
+  version = "3.16.9";

   src = fetchurl {
     url = "mirror://sourceforge/hplip/${name}.tar.gz";
-    sha256 = "1nay65q1zmx2jxiwn66n7mlr73azacz5097gw98kqqf90dh522f6";
+    sha256 = "19lp6xfm7ixfdkd77l7s89mph33qb0614gshsvfkqh51pakz536c";
   };

   plugin = fetchurl {
     url = "http://www.openprinting.org/download/printdriver/auxfiles/HP/plugins/${name}-plugin.run";
-    sha256 = "15qrcd3ndnxri6pfdfmsjyv2f3zfkig80yghs76jbsm106rp8g3q";
+    sha256 = "17ww6hickvhl3j1i4kawh87sr07jqgg6cwhilwqbafwlvmwsp53k";
   };

   hplipState =
@@ -54,8 +54,8 @@ stdenv.mkDerivation {
     libjpeg
     cups
     libusb1
-    pythonPackages.python
-    pythonPackages.wrapPython
+    python3Packages.python
+    python3Packages.wrapPython
     sane-backends
     dbus
     net_snmp
@@ -68,10 +68,10 @@ stdenv.mkDerivation {
     pkgconfig
   ];

-  pythonPath = with pythonPackages; [
+  pythonPath = with python3Packages; [
     dbus
     pillow
-    pygobject2
+    pygobject3
     recursivePthLoader
     reportlab
     usbutils
@@ -149,31 +149,18 @@ stdenv.mkDerivation {
     rm $out/etc/udev/rules.d/56-hpmud.rules
   '';

-  fixupPhase = ''
+  preFixup = ''
     # Wrap the user-facing Python scripts in $out/bin without turning the
-    # ones in $out /share into shell scripts (they need to be importable).
+    # ones in $out /share into shell scripts (they need to be importable)
     # Note that $out/bin contains only symlinks to $out/share.
     for bin in $out/bin/*; do
       py=`readlink -m $bin`
-      rm $bin
-      cp $py $bin
-      wrapPythonProgramsIn $bin "$out $pythonPath"
-      sed -i "s@$(dirname $bin)/[^ ]*@$py@g" $bin
+      new_name="$(dirname $py)/$(basename $bin)"
+      cp "$py" "$new_name"
+      ln -sf "$new_name" "$bin"
+      chmod -x "$py"
     done
-
-    # Remove originals. Knows a little too much about wrapPythonProgramsIn.
-    rm -f $out/bin/.*-wrapped
-
-    # Merely patching shebangs in $out/share does not cause trouble.
-    for i in $out/share/hplip{,/*}/*.py; do
-      substituteInPlace $i \
-        --replace /usr/bin/python \
-        ${pythonPackages.python}/bin/${pythonPackages.python.executable} \
-        --replace "/usr/bin/env python" \
-        ${pythonPackages.python}/bin/${pythonPackages.python.executable}
-    done
-
-    wrapPythonProgramsIn $out/lib "$out $pythonPath"
+    wrapPythonProgramsIn "$out" "$out $pythonPath"

     substituteInPlace $out/etc/hp/hplip.conf --replace /usr $out
   '' + stdenv.lib.optionalString (!withPlugin) ''
```

I use it like this:

``` ǹix
# /etc/nixos/configuration.nix
nixpkgs.config = {
  packagesOverrides = pkgs: rec {
    hplip = pkgs.hplip.override {                                                                                                                                          
      withPlugin = true;                                                                                                                                                   
    };
  };
};

printing = {
  enable = true;
  drivers = [ pkgs.hplip ];
}
```
