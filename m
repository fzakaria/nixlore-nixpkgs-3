From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] Rewrite debian-build
Date: Tue, 02 Apr 2019 11:33:12 +0000
Message-ID: <58777.patch.4a52c19a547a@nixpkgs.nixlore.dev>
In-Reply-To: <58777@nixpkgs.nixlore.dev>
References: <58777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58777/commits/4a52c19a547a9f5ec1fde2d75095f1dcabdbc494
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit rewrites the debian-build expression because it was
cluttered with uneccessary attribute sets.

All sets were merged into one set.

The attribute "name" was renamed so it can more easily be distinguished
from the "name" attribute of the resulting set.

This somehow fixes the build of debian packages in
`pkgs.buildRecDebpkg.makeDeb`. I don't know why.
---
 pkgs/build-support/release/debian-build.nix | 157 ++++++++++----------
 1 file changed, 77 insertions(+), 80 deletions(-)

diff --git a/pkgs/build-support/release/debian-build.nix b/pkgs/build-support/release/debian-build.nix
index 50419712bdcd..e8cea4a4e886 100644
--- a/pkgs/build-support/release/debian-build.nix
+++ b/pkgs/build-support/release/debian-build.nix
@@ -1,7 +1,7 @@
 # This function compiles a source tarball in a virtual machine image
 # that contains a Debian-like (i.e. dpkg-based) OS.
 
-{ name ? "debian-build"
+{ buildname ? "debian-build"
 , diskImage
 , src, stdenv, vmTools, checkinstall
 , fsTranslation ? false
@@ -13,90 +13,87 @@
 
 with stdenv.lib;
 
-assert builtins.isString name;
+assert builtins.isString buildname;
 assert builtins.isString diskImage.name;
 assert builtins.isAttrs  src;
 assert src ? version -> builtins.isString src.version;
 
-vmTools.runInLinuxImage (stdenv.mkDerivation (
-
-  {
-    doCheck = true;
-
-    prefix = "/usr";
-
-    prePhases = "installExtraDebsPhase sysInfoPhase";
-  }
-  //
-  {
-    inherit src diskImage stdenv checkinstall fsTranslation debProvides debRequires;
-    name = name + "-" + diskImage.name + (if src ? version then "-" + src.version else "");
-
-    # !!! cut&paste from rpm-build.nix
-    postHook = ''
-      . ${./functions.sh}
-      propagateImageName
-      src=$(findTarball $src)
-    '';
-
-    installExtraDebsPhase = ''
-      for i in $extraDebs; do
-        dpkg --install $(ls $i/debs/*.deb | sort | head -1)
-      done
-    '';
-
-    sysInfoPhase = ''
-      [ ! -f /etc/lsb-release ] || (source /etc/lsb-release; echo "OS release: $DISTRIB_DESCRIPTION")
-      echo "System/kernel: $(uname -a)"
-      if test -e /etc/debian_version; then echo "Debian release: $(cat /etc/debian_version)"; fi
-      header "installed Debian packages"
-      dpkg-query --list
+vmTools.runInLinuxImage (stdenv.mkDerivation {
+  doCheck       = true;
+  prefix        = "/usr";
+  prePhases     = "installExtraDebsPhase sysInfoPhase";
+  src           = src;
+  diskImage     = diskImage;
+  stdenv        = stdenv;
+  checkinstall  = checkinstall;
+  fsTranslation = fsTranslation;
+  debProvides   = debProvides;
+  debRequires   = debRequires;
+  name          = "${buildname}-${diskImage.name}";
+
+  # !!! cut&paste from rpm-build.nix
+  postHook = ''
+    . ${./functions.sh}
+    propagateImageName
+    src=$(findTarball $src)
+  '';
+
+  installExtraDebsPhase = ''
+    for i in $extraDebs; do
+      dpkg --install $(ls $i/debs/*.deb | sort | head -1)
+    done
+  '';
+
+  sysInfoPhase = ''
+    [ ! -f /etc/lsb-release ] || (source /etc/lsb-release; echo "OS release: $DISTRIB_DESCRIPTION")
+    echo "System/kernel: $(uname -a)"
+    if test -e /etc/debian_version; then echo "Debian release: $(cat /etc/debian_version)"; fi
+    header "installed Debian packages"
+    dpkg-query --list
+    stopNest
+  '';
+
+  installPhase = ''
+    eval "$preInstall"
+    export LOGNAME=root
+
+    # otherwise build hangs when it wants to display
+    # the log file
+    export PAGER=cat
+    ${checkinstall}/sbin/checkinstall --nodoc -y -D \
+      --fstrans=${if fsTranslation then "yes" else "no"} \
+      --requires="${concatStringsSep "," debRequires}" \
+      --provides="${concatStringsSep "," debProvides}" \
+      ${if (src ? version) then "--pkgversion=$(echo ${src.version} | tr _ -)"
+                           else "--pkgversion=0.0.0"} \
+      ''${debMaintainer:+--maintainer="'$debMaintainer'"} \
+      ''${debName:+--pkgname="'$debName'"} \
+      $checkInstallFlags \
+      -- \
+      $SHELL -c "''${installCommand:-make install}"
+
+    mkdir -p $out/debs
+    find . -name "*.deb" -exec cp {} $out/debs \;
+
+    [ "$(echo $out/debs/*.deb)" != "" ]
+
+    for i in $out/debs/*.deb; do
+      header "Generated DEB package: $i"
+      dpkg-deb --info "$i"
+      pkgName=$(dpkg-deb -W "$i" | awk '{print $1}')
+      echo "file deb $i" >> $out/nix-support/hydra-build-products
       stopNest
-    '';
-
-    installPhase = ''
-      eval "$preInstall"
-      export LOGNAME=root
-
-      # otherwise build hangs when it wants to display
-      # the log file
-      export PAGER=cat
-      ${checkinstall}/sbin/checkinstall --nodoc -y -D \
-        --fstrans=${if fsTranslation then "yes" else "no"} \
-        --requires="${concatStringsSep "," debRequires}" \
-        --provides="${concatStringsSep "," debProvides}" \
-        ${if (src ? version) then "--pkgversion=$(echo ${src.version} | tr _ -)"
-                             else "--pkgversion=0.0.0"} \
-        ''${debMaintainer:+--maintainer="'$debMaintainer'"} \
-        ''${debName:+--pkgname="'$debName'"} \
-        $checkInstallFlags \
-        -- \
-        $SHELL -c "''${installCommand:-make install}"
-
-      mkdir -p $out/debs
-      find . -name "*.deb" -exec cp {} $out/debs \;
-
-      [ "$(echo $out/debs/*.deb)" != "" ]
-
-      for i in $out/debs/*.deb; do
-        header "Generated DEB package: $i"
-        dpkg-deb --info "$i"
-        pkgName=$(dpkg-deb -W "$i" | awk '{print $1}')
-        echo "file deb $i" >> $out/nix-support/hydra-build-products
-        stopNest
-      done
-      dpkg -i $out/debs/*.deb
-
-      for i in $extraDebs; do
-        echo "file deb-extra $(ls $i/debs/*.deb | sort | head -1)" >> $out/nix-support/hydra-build-products
-      done
+    done
+    dpkg -i $out/debs/*.deb
 
-      eval "$postInstall"
-    ''; # */
+    for i in $extraDebs; do
+      echo "file deb-extra $(ls $i/debs/*.deb | sort | head -1)" >> $out/nix-support/hydra-build-products
+    done
 
-    meta = (if args ? meta then args.meta else {}) // {
-      description = "Deb package for ${diskImage.fullName}";
-    };
-  }
+    eval "$postInstall"
+  ''; # */
 
-))
+  meta = (if args ? meta then args.meta else {}) // {
+    description = "Deb package for ${diskImage.fullName}";
+  };
+})
