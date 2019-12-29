From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] warsaw-bin: init at 2.21.1.13
Date: Sun, 29 Dec 2019 11:00:58 +0000
Message-ID: <76636.patch.54717ffbf729@nixpkgs.nixlore.dev>
In-Reply-To: <76636@nixpkgs.nixlore.dev>
References: <76636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76636/commits/54717ffbf729dbf9be1c68bc7202e1303ecb2bd9
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/warsaw-bin/default.nix | 111 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |   2 +
 2 files changed, 113 insertions(+)
 create mode 100644 pkgs/servers/warsaw-bin/default.nix

diff --git a/pkgs/servers/warsaw-bin/default.nix b/pkgs/servers/warsaw-bin/default.nix
new file mode 100644
index 000000000000..13426672b0fb
--- /dev/null
+++ b/pkgs/servers/warsaw-bin/default.nix
@@ -0,0 +1,111 @@
+{ stdenv
+, lib
+, buildFHSUserEnv
+, fetchurl
+, dpkg
+, pkg-config
+, chrpath
+, openssl
+, curl
+, dbus
+, nss
+, at-spi2-core
+, gtk2
+, xorg
+, python3Packages
+, mc
+, hello
+, sudo
+, firefox-bin
+, autoPatchelfHook
+}:
+
+let
+  warsaw-bin-core = stdenv.mkDerivation rec {
+    pname = "warsaw-bin-core";
+    version = "2.21.1.13";
+
+    src = fetchurl {
+      url = "https://cloud.gastecnologia.com.br/gas/diagnostico/warsaw_setup_64.deb";
+      sha256 = "sha256-Xd6MRbR33g6dBaBj9mxdmRIkgOFxM0IaKVSxU0SmyUI=";
+    };
+
+    # src = fetchurl {
+    #   url = "https://cloud.gastecnologia.com.br/cef/warsaw/install/GBPCEFwr64.deb";
+    #   sha256 = "sha256-Ll+Joc6Ayp7EHx89fhNegpIcvat1UKEidHpWH6ulQhI=";
+    # };
+
+    nativeBuildInputs = [
+      dpkg
+      pkg-config
+      chrpath
+      python3Packages.wrapPython
+      autoPatchelfHook
+    ];
+
+    buildInputs = [
+      openssl
+      curl
+      dbus
+      nss
+      at-spi2-core
+      gtk2
+      python3Packages.python
+      mc
+      firefox-bin
+    ];
+
+    unpackPhase = ''
+      dpkg-deb -x ${src} ./
+    '';
+
+    installPhase = ''
+      echo ---------------
+      find -ls | sort
+      echo ---------------
+      mkdir -p $out
+      cp -a etc $out
+      cp -a usr/* $out
+      cp -a lib $out
+      echo ---------------
+      find $out -ls | sort
+      echo ---------------
+    '';
+
+    dontConfigure = true;
+
+    dontBuild = true;
+
+    dontPatchELF = true;
+  };
+
+in
+# warsaw-bin-core
+
+buildFHSUserEnv {
+  name = "warsaw-bin";
+
+  targetPkgs = pkgs: with pkgs; [
+    at-spi2-core
+    curl
+    dbus
+    gtk2
+    nss
+    openssl
+    sudo
+    warsaw-bin-core
+    firefox-bin
+    #ping
+  ];
+
+  runScript = "bash";
+
+  meta = with lib; {
+    description = "Banking security tool developed by GAS Tecnologia";
+    homepage = "https://diagnostico.gasantifraud.com";
+    license = licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ romildo ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4fff00464e4c..aee6be2cef64 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22233,6 +22233,8 @@ with pkgs;
 
   wallabag = callPackage ../servers/web-apps/wallabag { };
 
+  warsaw-bin = callPackage ../servers/warsaw-bin { };
+
   webdav = callPackage ../servers/webdav { };
 
   webdav-server-rs = callPackage ../servers/webdav-server-rs { };
