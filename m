From: "LQR471814" <42160088+LQR471814@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] canon-cups-ufr2: fix runtime crashes while printing
Date: Sat, 12 Sep 2026 14:40:15 +0000
Message-ID: <562609.patch.3a7152ed697e@nixpkgs.nixlore.dev>
In-Reply-To: <562609@nixpkgs.nixlore.dev>
References: <562609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562609/commits/3a7152ed697e1cbbcdd5783019a3dc63962783d7
X-GitHub-Login: LQR471814
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Grok 4.6 on Cursor & GPT 5.6-Sol on Codex

canon-cups-ufr2: fix missing cnpkbidir
---
 maintainers/maintainer-list.nix             |   5 +
 pkgs/by-name/ca/canon-cups-ufr2/package.nix | 251 +++++++++++++-------
 2 files changed, 166 insertions(+), 90 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6e2b8a9b5ef9..fcb1cec3c3ef 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17293,6 +17293,11 @@
     name = "Loïs Postula";
     keys = [ { fingerprint = "0B4A E7C7 D3B7 53F5 3B3D  774C 3819 3C6A 09C3 9ED1"; } ];
   };
+  lqr471814 = {
+    github = "lqr471814";
+    githubId = 42160088;
+    name = "Sid Hu";
+  };
   lrewega = {
     email = "lrewega@c32.ca";
     github = "lrewega";
diff --git a/pkgs/by-name/ca/canon-cups-ufr2/package.nix b/pkgs/by-name/ca/canon-cups-ufr2/package.nix
index 80d944ebdcd0..05357462b152 100644
--- a/pkgs/by-name/ca/canon-cups-ufr2/package.nix
+++ b/pkgs/by-name/ca/canon-cups-ufr2/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  buildFHSEnv,
   writeTextFile,
   writeScript,
   fetchurl,
@@ -100,118 +101,188 @@ let
       }
     '';
   };
-in
-stdenv.mkDerivation rec {
-  pname = "canon-cups-ufr2";
-  inherit version;
-  src = src_canon;
-
-  # we can't let patchelf remove unnecessary RPATHs because the driver uses dlopen to load libjpeg and libgcrypt
-  dontPatchELF = true;
-
-  postUnpack = ''
-    export sourceRoot=$PWD/$sourceRoot
-    (
-      cd $sourceRoot
-      tar -xf Sources/cnrdrvcups-lb-${version}-1.${suffix2}.tar.xz
-    )
-  '';
+  driver = stdenv.mkDerivation rec {
+    pname = "canon-cups-ufr2";
+    inherit version;
+    src = src_canon;
 
-  patches = [
-    ./replace_incorrect_int_with_char.patch
-  ];
+    # we can't let patchelf remove unnecessary RPATHs because the driver uses dlopen to load libjpeg and libgcrypt
+    dontPatchELF = true;
 
-  postPatch = ''
-    substituteInPlace $(find cnrdrvcups-lb-${version}/cngplp -name Makefile.am) \
-      --replace-quiet /usr/include/libxml2/ ${libxml2_13.dev}/include/libxml2/
+    postUnpack = ''
+      export sourceRoot=$PWD/$sourceRoot
+      (
+        cd $sourceRoot
+        tar -xf Sources/cnrdrvcups-lb-${version}-1.${suffix2}.tar.xz
+      )
+    '';
 
-    substituteInPlace \
-      cnrdrvcups-common-${version}/{{backend,cngplp/src,rasterfilter}/Makefile.am,rasterfilter/cnrasterproc.h} \
-      cnrdrvcups-lb-${version}/{cngplp/files,pdftocpca}/Makefile.am \
-      --replace-fail /usr "$out"
+    patches = [
+      ./replace_incorrect_int_with_char.patch
+    ];
 
-    substituteInPlace cnrdrvcups-common-${version}/cngplp/Makefile.am \
-      --replace-fail etc/cngplp "$out/etc/cngplp"
+    postPatch = ''
+      substituteInPlace $(find cnrdrvcups-lb-${version}/cngplp -name Makefile.am) \
+        --replace-quiet /usr/include/libxml2/ ${libxml2_13.dev}/include/libxml2/
 
-    patchShebangs cnrdrvcups-common-${version} cnrdrvcups-lb-${version}
-  '';
+      substituteInPlace \
+        cnrdrvcups-common-${version}/{{backend,cngplp/src,rasterfilter}/Makefile.am,rasterfilter/cnrasterproc.h} \
+        cnrdrvcups-lb-${version}/{cngplp/files,pdftocpca}/Makefile.am \
+        --replace-fail /usr "$out"
 
-  nativeBuildInputs = [
-    makeWrapper
-    unzip
-    autoconf
-    automake
-    libtool
-    pkg-config
-  ];
+      substituteInPlace cnrdrvcups-common-${version}/cngplp/Makefile.am \
+        --replace-fail etc/cngplp "$out/etc/cngplp"
 
-  inherit buildInputs;
-
-  configureScript = writeScript "canon-cups-ufr2-configure" ''
-    set -eu
-    # Update old automake files
-    for dir in \
-      cnrdrvcups-common-${version}/{backend,buftool,cngplp,cnjbig,rasterfilter} \
-      cnrdrvcups-lb-${version}/{cngplp/files,cngplp,cpca,pdftocpca}
-    do
-      echo autoreconf $dir
-      pushd "$dir"
-      # For some reason, autoreconf fails to create ltmain.sh on first run.
-      autoreconf --force --install --warnings=none || autoreconf --force --install --warnings=none
-      popd
-    done
+      patchShebangs cnrdrvcups-common-${version} cnrdrvcups-lb-${version}
+    '';
 
-    awk -f ${convertSpec} -v phase=setup cnrdrvcups-lb.spec | bash -eux
-  '';
+    nativeBuildInputs = [
+      makeWrapper
+      unzip
+      autoconf
+      automake
+      libtool
+      pkg-config
+    ];
 
-  buildPhase = ''
-    runHook preBuild
+    inherit buildInputs;
 
-    awk -f ${convertSpec} -v phase=build cnrdrvcups-lb.spec | bash -eux
+    configureScript = writeScript "canon-cups-ufr2-configure" ''
+      set -eu
+      # Update old automake files
+      for dir in \
+        cnrdrvcups-common-${version}/{backend,buftool,cngplp,cnjbig,rasterfilter} \
+        cnrdrvcups-lb-${version}/{cngplp/files,cngplp,cpca,pdftocpca}
+      do
+        echo autoreconf $dir
+        pushd "$dir"
+        # For some reason, autoreconf fails to create ltmain.sh on first run.
+        autoreconf --force --install --warnings=none || autoreconf --force --install --warnings=none
+        popd
+      done
 
-    runHook postBuild
-  '';
+      awk -f ${convertSpec} -v phase=setup cnrdrvcups-lb.spec | bash -eux
+    '';
 
-  installPhase = ''
-    runHook preInstall
+    buildPhase = ''
+      runHook preBuild
+
+      awk -f ${convertSpec} -v phase=build cnrdrvcups-lb.spec | bash -eux
+
+      runHook postBuild
+    '';
 
-    awk -f ${convertSpec} -v phase=install cnrdrvcups-lb.spec | bash -eux
+    installPhase = ''
+      runHook preInstall
 
-    (
-      cd $out/lib
+      awk -f ${convertSpec} -v phase=install cnrdrvcups-lb.spec | bash -eux
 
-      patchelf --set-rpath "$(cat $NIX_CC/nix-support/orig-cc)/lib:${libs pkgs}:${lib.getLib stdenv.cc.cc}/lib:${stdenv.cc.libc}/lib:$out/lib" libcanonufr2r.so.1.0.0
-      patchelf --set-rpath "$(cat $NIX_CC/nix-support/orig-cc)/lib:${libs pkgs}:${lib.getLib stdenv.cc.cc}/lib:${stdenv.cc.libc}/lib" libcaepcmufr2.so.1.0
-      patchelf --set-rpath "$(cat $NIX_CC/nix-support/orig-cc)/lib:${libs pkgs}:${lib.getLib stdenv.cc.cc}/lib:${stdenv.cc.libc}/lib" libColorGearCufr2.so.2.0.0
-    )
+      (
+        cd $out/lib
 
-    (
-      cd $out/bin
-      patchelf --set-interpreter "$(cat ${ld64})" --set-rpath "${lib.makeLibraryPath buildInputs}:${lib.getLib stdenv.cc.cc}/lib:${stdenv.cc.libc}/lib" cnsetuputil2 cnpdfdrv
-      patchelf --set-interpreter "$(cat ${ld64})" --set-rpath "${lib.makeLibraryPath buildInputs}:${lib.getLib stdenv.cc.cc}/lib:${stdenv.cc.libc}/lib:$out/lib" cnpkbidir cnrsdrvufr2 cnpkmoduleufr2r cnjbigufr2
+        patchelf --set-rpath "$(cat $NIX_CC/nix-support/orig-cc)/lib:${libs pkgs}:${lib.getLib stdenv.cc.cc}/lib:${stdenv.cc.libc}/lib:$out/lib" libcanonufr2r.so.1.0.0
+        patchelf --set-rpath "$(cat $NIX_CC/nix-support/orig-cc)/lib:${libs pkgs}:${lib.getLib stdenv.cc.cc}/lib:${stdenv.cc.libc}/lib" libcaepcmufr2.so.1.0
+        patchelf --set-rpath "$(cat $NIX_CC/nix-support/orig-cc)/lib:${libs pkgs}:${lib.getLib stdenv.cc.cc}/lib:${stdenv.cc.libc}/lib" libColorGearCufr2.so.2.0.0
+        wrapProgram $out/lib/cups/filter/rastertoufr2 \
+          --prefix PATH ":" "$out/bin" \
+          --prefix LD_LIBRARY_PATH ":" "$out/lib" \
+          --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
+          --set NIX_REDIRECTS /usr/bin=$out/bin:/usr/share=$out/share:/etc/cngplp2=$out/etc/cngplp2:/usr/local/canon/lib/profiles=$out/share/caepcm/ufr2
+      )
 
-      wrapProgram $out/bin/cnrsdrvufr2 \
+      (
+        cd $out/bin
+        patchelf --set-interpreter "$(cat ${ld64})" --set-rpath "${lib.makeLibraryPath buildInputs}:${lib.getLib stdenv.cc.cc}/lib:${stdenv.cc.libc}/lib" cnsetuputil2 cnpdfdrv
+        patchelf --set-interpreter "$(cat ${ld64})" --set-rpath "${lib.makeLibraryPath buildInputs}:${lib.getLib stdenv.cc.cc}/lib:${stdenv.cc.libc}/lib:$out/lib" cnpkbidir cnrsdrvufr2 cnpkmoduleufr2r cnjbigufr2
+
+        wrapProgram $out/bin/cnpkbidir \
+          --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
+          --set NIX_REDIRECTS /usr/share/cnpkbidir=$out/share/cnpkbidir
+
+        wrapProgram $out/bin/cnrsdrvufr2 \
+          --prefix LD_LIBRARY_PATH ":" "$out/lib" \
+          --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
+          --set NIX_REDIRECTS /usr/bin/cnpkmoduleufr2r=$out/bin/cnpkmoduleufr2r:/usr/bin/cnjbigufr2=$out/bin/cnjbigufr2
+
+        wrapProgram $out/bin/cnsetuputil2 \
+          --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
+          --set NIX_REDIRECTS /usr/share/cnsetuputil2=$out/usr/share/cnsetuputil2
+      )
+
+      makeWrapper "${ghostscript}/bin/gs" "$out/bin/gs" \
         --prefix LD_LIBRARY_PATH ":" "$out/lib" \
-        --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
-        --set NIX_REDIRECTS /usr/bin/cnpkmoduleufr2r=$out/bin/cnpkmoduleufr2r:/usr/bin/cnjbigufr2=$out/bin/cnjbigufr2
+        --prefix PATH ":" "$out/bin"
+
+      runHook postInstall
+    '';
+
+    meta = {
+      description = "CUPS Linux drivers for Canon printers";
+      homepage = "http://www.canon.com/";
+      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+      license = lib.licenses.unfree;
+      maintainers = with lib.maintainers; [
+        lluchs
+        lqr471814
+      ];
+    };
+  };
+in
+buildFHSEnv {
+  pname = "canon-cups-ufr2";
+  version = version;
+  executableName = "canon-cups-ufr2-fhs";
+  nativeBuildInputs = [ makeWrapper ];
 
-      wrapProgram $out/bin/cnsetuputil2 \
-        --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
-        --set NIX_REDIRECTS /usr/share/cnsetuputil2=$out/usr/share/cnsetuputil2
-    )
+  # cnrsdrvufr2 and the proprietary helpers it starts are not all part of
+  # the source tree we build above.  In particular, some of them use raw
+  # execve(2) calls with FHS paths, so libredirect cannot make them work.
+  # Put the complete driver closure in the FHS environment and provide the
+  # paths those binaries expect there.
+  targetPkgs = fhsPkgs: [
+    fhsPkgs.cups
+    fhsPkgs.zlib
+    fhsPkgs.jbigkit
+    fhsPkgs.libjpeg
+    fhsPkgs.libgcrypt
+    fhsPkgs.glib
+    fhsPkgs.gtk3
+    fhsPkgs.libxml2_13
+    fhsPkgs.gdk-pixbuf
+    fhsPkgs.pango
+    fhsPkgs.cairo
+    fhsPkgs.atk
+  ];
+  extraBuildCommands = ''
+    mkdir -p $out/usr/bin $out/usr/share $out/etc $out/usr/local/canon/lib
+    ln -s ${driver}/bin/cnjbigufr2 $out/usr/bin/cnjbigufr2
+    ln -s ${driver}/bin/cnpkmoduleufr2r $out/usr/bin/cnpkmoduleufr2r
+    ln -s ${driver}/share/cnpkbidir $out/usr/share/cnpkbidir
+  '';
+
+  # buildFHSEnv normally replaces /etc with a private tmpfs.  The CUPS filter
+  # passes its live PPD to cnrsdrvufr2 via a path below /etc/cups, so expose
+  # that directory inside the FHS namespace as well.
+  extraBwrapArgs = [ "--ro-bind-try /etc/cups /etc/cups" ];
 
-    makeWrapper "${ghostscript}/bin/gs" "$out/bin/gs" \
-      --prefix LD_LIBRARY_PATH ":" "$out/lib" \
-      --prefix PATH ":" "$out/bin"
+  # The FHS wrapper is also used as the implementation for every driver
+  # entry point that CUPS or another helper may invoke directly.
+  runScript = "${stdenv.shell} -c 'command=\"$1\"; shift; exec \"$command\" \"$@\"' --";
+  extraInstallCommands = ''
+    cp -a ${driver}/. $out/
+    chmod -R u+w $out
 
-    runHook postInstall
+    for binary in cnpkmoduleufr2r cnjbigufr2; do
+      rm -f $out/bin/$binary
+      makeWrapper $out/bin/canon-cups-ufr2-fhs $out/bin/$binary \
+        --add-flags ${driver}/bin/$binary
+    done
+    rm -f $out/lib/cups/filter/rastertoufr2
+    makeWrapper $out/bin/canon-cups-ufr2-fhs $out/lib/cups/filter/rastertoufr2 \
+      --add-flags ${driver}/lib/cups/filter/rastertoufr2
   '';
 
-  meta = {
-    description = "CUPS Linux drivers for Canon printers";
-    homepage = "http://www.canon.com/";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ lluchs ];
+  meta = driver.meta // {
+    description = "CUPS Linux drivers for Canon printers (FHS runtime)";
   };
 }
