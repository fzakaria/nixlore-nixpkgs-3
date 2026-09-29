From: =?utf-8?q?Daniels_=C5=A0atcs?= <dev@dshatz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eparakstitajs3: init at 1.12.1, eparaksts-middleware: init at 2.2.22, eparaksts-browser-extension: init at 2.4.1-1
Date: Tue, 29 Sep 2026 16:59:25 +0000
Message-ID: <568323.patch.f86a238505fd@nixpkgs.nixlore.dev>
In-Reply-To: <568323@nixpkgs.nixlore.dev>
References: <568323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568323/commits/f86a238505fde5916ccceff41d3dff3272e8faba
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../context-actions/eparakstitajs3.desktop    |  31 +++++
 pkgs/by-name/ep/eparakstitajs3/package.nix    | 109 +++++++++++++++++
 .../eparaksts-browser-extension/package.nix   | 115 ++++++++++++++++++
 .../ep/eparaksts-middleware/package.nix       |  89 ++++++++++++++
 4 files changed, 344 insertions(+)
 create mode 100644 pkgs/by-name/ep/eparakstitajs3/context-actions/eparakstitajs3.desktop
 create mode 100644 pkgs/by-name/ep/eparakstitajs3/package.nix
 create mode 100644 pkgs/by-name/ep/eparaksts-browser-extension/package.nix
 create mode 100644 pkgs/by-name/ep/eparaksts-middleware/package.nix

diff --git a/pkgs/by-name/ep/eparakstitajs3/context-actions/eparakstitajs3.desktop b/pkgs/by-name/ep/eparakstitajs3/context-actions/eparakstitajs3.desktop
new file mode 100644
index 000000000000..512c6876effc
--- /dev/null
+++ b/pkgs/by-name/ep/eparakstitajs3/context-actions/eparakstitajs3.desktop
@@ -0,0 +1,31 @@
+[Desktop Entry]
+Type=Service
+MimeType=application/pdf;application/vnd.etsi.asic-e+zip;application/lv.eme.edoc;inode/directory;
+Actions=SignPDF;SignEDOC;Extract;NewContainer;Batch;
+Icon=eparakstitajs3
+X-KDE-Submenu=eParakstītājs
+
+[Desktop Action SignPDF]
+Name=Sign as PDF
+Icon=@out@/share/eparakstitajs3/eparakstitajs3.xpm
+Exec=@out@/bin/eparakstitajs3 -signpdf %F
+
+[Desktop Action SignEDOC]
+Name=Sign as eDOC
+Icon=@out@/share/eparakstitajs3/eparakstitajs3.xpm
+Exec=@out@/bin/eparakstitajs3 -sign %F
+
+[Desktop Action Extract]
+Name=Extract with eParakstītājs
+Icon=archive-extract
+Exec=@out@/bin/eparakstitajs3 -export %F
+
+[Desktop Action NewContainer]
+Name=New with eParakstītājs
+Icon=document-new
+Exec=@out@/bin/eparakstitajs3 -new %F
+
+[Desktop Action Batch]
+Name=Batch with eParakstītājs
+Icon=document-multiple
+Exec=@out@/bin/eparakstitajs3 -batch %F
diff --git a/pkgs/by-name/ep/eparakstitajs3/package.nix b/pkgs/by-name/ep/eparakstitajs3/package.nix
new file mode 100644
index 000000000000..5b9229c28f73
--- /dev/null
+++ b/pkgs/by-name/ep/eparakstitajs3/package.nix
@@ -0,0 +1,109 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  xdg-utils,
+  glib,
+  gtk3,
+  libGL,
+  libx11,
+  libxxf86vm,
+  libxtst,
+  zlib,
+  pcsclite,
+  buildFHSEnv,
+  writeShellScriptBin,
+  eparaksts-middleware,
+  dpkg,
+}:
+
+let
+  name = "eparakstitajs3";
+  version = "1.12.1";
+  dpkg-stub = writeShellScriptBin "dpkg" ''
+    if [ "$1" = "-s" ]; then
+      if [ "$2" == "latvia-eid-middleware" ]; then
+          echo "Package: $2"
+          echo "Status: install ok installed"
+          echo "Version: ${eparaksts-middleware.version}"
+      elif [ "$2" == "eparakstitajs3" ]; then
+          echo "Package: $2"
+          echo "Status: install ok installed"
+          echo "Version: ${version}"
+      fi
+      exit 0
+    fi
+    exit 1
+  '';
+
+  desktopFile = ./context-actions/eparakstitajs3.desktop;
+  eparakstitajs3 = stdenv.mkDerivation {
+    inherit version name;
+    src = fetchurl {
+      url = "https://www.eparaksts.lv/files/ep3updates/debian/pool/eparaksts/e/eparakstitajs3/eparakstitajs3_${version}-resolute_amd64.deb";
+      hash = "sha256-GRWM0/eyP1QLOLTWTo4hzG/pITISS/0Wu+67D7vLWvA=";
+    };
+
+    nativeBuildInputs = [
+      dpkg
+    ];
+
+    unpackPhase = ''
+      dpkg-deb -x $src .
+    '';
+
+    installPhase = ''
+      mkdir -p $out/usr/lib $out/usr/share
+      cp -r usr/lib/eparakstitajs3/* $out/usr
+      cp -r usr/share/* $out/usr/share
+
+      CFG_FILE=$out/usr/lib/app/eparakstitajs3.cfg
+      echo "java-options=-Dprism.verbose=true" >> "$CFG_FILE"
+      echo "java-options=-Dprism.forceGPU=true" >> "$CFG_FILE"
+
+
+        mkdir -p $out/usr/share/kio/servicemenus
+
+        cp ${desktopFile} $out/usr/share/kio/servicemenus/eparakstitajs3.desktop
+    '';
+  };
+in
+buildFHSEnv {
+  inherit version name;
+
+  targetPkgs = pkgs: [
+    eparaksts-middleware
+    pcsclite
+    zlib
+    glib
+    libx11
+    gtk3
+    libxtst
+    dpkg-stub
+    libxxf86vm
+    libGL
+    xdg-utils
+    eparakstitajs3
+  ];
+
+  extraInstallCommands = ''
+    mkdir -p $out/share
+    cp -r ${eparakstitajs3}/usr/share/* $out/share
+
+    substituteInPlace "$out/share/applications/eparakstitajs3.desktop" \
+        --replace-fail "/usr/bin/eparakstitajs3 %F" "$out/bin/eparakstitajs3 %F"
+
+    substituteInPlace "$out/share/kio/servicemenus/eparakstitajs3.desktop" \
+      --subst-var out
+  '';
+
+  runScript = "${eparakstitajs3}/usr/bin/eparakstitajs3";
+  meta = {
+    description = "eParakstītājs 3.0 signing application";
+    homepage = "https://www.eparaksts.lv";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ dshatz ];
+    mainProgram = "eparakstitajs3";
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/by-name/ep/eparaksts-browser-extension/package.nix b/pkgs/by-name/ep/eparaksts-browser-extension/package.nix
new file mode 100644
index 000000000000..3a9c8d7058f5
--- /dev/null
+++ b/pkgs/by-name/ep/eparaksts-browser-extension/package.nix
@@ -0,0 +1,115 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  dpkg,
+  autoPatchelfHook,
+  pcsclite,
+  qt6,
+  eparaksts-middleware,
+  desktop-file-utils,
+  buildFHSEnv,
+}:
+
+let
+  version = "2.4.1-1";
+  name = "eparaksts-browser-extension";
+  jsonname = "lv.eparaksts.eparaksts_chrome_extension.json";
+  eparaksts-browser-extension = stdenv.mkDerivation (finalAttrs: {
+
+    inherit name version;
+    src = fetchurl {
+      url = "https://www.eparaksts.lv/files/ep3updates/debian/pool/eparaksts/e/eparaksts-token-signing/eparaksts-token-signing_${version}_amd64.deb";
+      hash = "sha256-VRV+9ttLnhT5JmbLRZGkdsbLJCDcemApHsvFpf64/GU=";
+    };
+
+    nativeBuildInputs = [
+      dpkg
+      autoPatchelfHook
+      qt6.wrapQtAppsHook
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      desktop-file-utils
+    ];
+
+    buildInputs = [
+      pcsclite
+      qt6.qtbase
+    ];
+
+    unpackPhase = ''
+      dpkg-deb -x $src .
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      jsonpath=usr/share/eparaksts-chrome-extension
+      mkdir -p $out/bin $out/lib $out/share/applications $out/etc
+
+      cp -r usr/bin/* $out/bin
+      cp -r usr/share/applications/* $out/share/applications
+      cp --parents $jsonpath/eparaksts-chrome-extension.xpm $out/
+
+      cp -r usr/lib/* $out/lib
+
+      # chrom(ium) native messaging host jsons.
+      echo "Copying $jsonpath/${jsonname}"
+      cp --parents $jsonpath/${jsonname} \
+        $out/
+
+      ln -s $out/$jsonpath/eparaksts-chrome-extension.xpm $out/usr/share
+      mkdir -p $out/etc/chromium/native-messaging-hosts $out/etc/chromium-browser/native-messaging-hosts
+      cp $out/usr/share/eparaksts-chrome-extension/${jsonname} $out/etc/chromium/native-messaging-hosts/${jsonname}
+      cp $out/usr/share/eparaksts-chrome-extension/${jsonname} $out/etc/chromium-browser/native-messaging-hosts/${jsonname}
+
+      desktop-file-edit \
+          --set-key="Icon" --set-value="$out/$jsonpath/eparaksts-chrome-extension.xpm" \
+          --set-key="StartupWMClass" --set-value="eparaksts-chrome-extension" \
+          --set-key="Exec" --set-value="${placeholder "out"}/bin/eparaksts-chrome-extension" \
+          $out/share/applications/eparaksts-chrome-extension.desktop
+
+      runHook postInstall
+    '';
+  });
+in
+buildFHSEnv {
+  inherit name version;
+  targetPkgs = pkgs: [
+    eparaksts-middleware
+    eparaksts-browser-extension
+  ];
+  extraInstallCommands = ''
+    mkdir -p $out/lib/mozilla $out/share/applications
+    mkdir -p $out/usr/share/eparaksts-chrome-extension
+
+    # Desktop file
+    ln -s ${eparaksts-browser-extension}/share/applications/* $out/share/applications
+
+    # Firefox json
+    cp -r ${eparaksts-browser-extension}/lib/mozilla/* $out/lib/mozilla/
+
+    # Chrome json
+    cp -r ${eparaksts-browser-extension}/usr/share/eparaksts-chrome-extension/* $out/usr/share/eparaksts-chrome-extension
+
+    # Symlinks for chromium
+    mkdir -p $out/etc/chromium/native-messaging-hosts
+    ln -s $out/usr/share/eparaksts-chrome-extension/${jsonname} $out/etc/chromium/native-messaging-hosts/${jsonname}
+
+    # Replace native messaging host paths with fhs paths.
+    substituteInPlace "$out/lib/mozilla/native-messaging-hosts/${jsonname}" \
+      --replace-fail "/usr/bin/eparaksts-chrome-extension" "$out/bin/eparaksts-browser-extension"
+
+    substituteInPlace "$out/usr/share/eparaksts-chrome-extension/${jsonname}" \
+      --replace-fail "/usr/bin/eparaksts-chrome-extension" "$out/bin/eparaksts-browser-extension"
+  '';
+  runScript = "${eparaksts-browser-extension}/bin/eparaksts-chrome-extension";
+
+  meta = {
+    description = "eParaksts browser extension counterpart.";
+    homepage = "https://www.eparaksts.lv";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ dshatz ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/by-name/ep/eparaksts-middleware/package.nix b/pkgs/by-name/ep/eparaksts-middleware/package.nix
new file mode 100644
index 000000000000..a1417204cdbd
--- /dev/null
+++ b/pkgs/by-name/ep/eparaksts-middleware/package.nix
@@ -0,0 +1,89 @@
+{
+  stdenv,
+  fetchurl,
+  dpkg,
+  autoPatchelfHook,
+  pcsclite,
+  zlib,
+  glib,
+  gtk2,
+  libsm,
+  libxxf86vm,
+  libGLU,
+  buildFHSEnv,
+  lib,
+}:
+let
+  unwrapped = stdenv.mkDerivation (finalAttrs: {
+    name = "latvia-eid-middleware-unwrapped";
+    version = "2.2.22";
+
+    src = fetchurl {
+      url = "https://www.eparaksts.lv/files/ep3updates/debian/pool/eparaksts/l/latvia-eid-middleware/latvia-eid-middleware_${finalAttrs.version}-1_amd64.deb";
+      hash = "sha256-pyfvaO+u6IqkeeVsniqbgppmRcwyzh6uEIrCHmsNnkE=";
+    };
+
+    nativeBuildInputs = [
+      dpkg
+      autoPatchelfHook
+    ];
+
+    buildInputs = [
+      glib
+      gtk2
+      libGLU
+      pcsclite
+      libsm
+      libxxf86vm
+      zlib
+    ];
+
+    unpackPhase = ''
+      runHook preUnpack
+      dpkg-deb -x $src .
+      runHook postUnpack
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/opt
+      cp -r opt/* $out/opt
+      cp -r opt/latvia-eid/* $out/
+
+      runHook postInstall
+    '';
+  });
+  eidlv-pintool = buildFHSEnv {
+    name = "eidlv-pintool";
+    inherit (unwrapped) version;
+    targetPkgs = pkgs: [
+      unwrapped
+    ];
+    runScript = "${unwrapped}/bin/eidlv-pintool";
+  };
+in
+# Combine unwrapped middleware package with fhs-wrapped eidlv-pintool.
+stdenv.mkDerivation {
+  name = "eparaksts-middleware";
+  version = unwrapped.version;
+  dontUnpack = true;
+  dontBuild = true;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  installPhase = ''
+    cp -r ${unwrapped} $out
+    chmod -R +w $out
+    ln -sf ${eidlv-pintool}/bin/eidlv-pintool $out/bin/eidlv-pintool
+  '';
+
+  meta = {
+    description = "Latvia eID signing middleware.";
+    homepage = "https://www.eparaksts.lv";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ dshatz ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
