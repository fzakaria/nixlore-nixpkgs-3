From: "Demyan Rogozhin" <Demyan.Rogozhin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] particl-qt: init at 0.18.1.4
Date: Sun, 16 Sep 2018 19:42:59 +0000
Message-ID: <46760.patch.276e8455b55c@nixpkgs.nixlore.dev>
In-Reply-To: <46760@nixpkgs.nixlore.dev>
References: <46760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46760/commits/276e8455b55c0242d3380f368b0382bd45437a47
X-GitHub-Login: demyanrogozhin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/particl/particl-qt.nix        | 87 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 88 insertions(+)
 create mode 100644 pkgs/applications/blockchains/particl/particl-qt.nix

diff --git a/pkgs/applications/blockchains/particl/particl-qt.nix b/pkgs/applications/blockchains/particl/particl-qt.nix
new file mode 100644
index 000000000000..b05994be5d0e
--- /dev/null
+++ b/pkgs/applications/blockchains/particl/particl-qt.nix
@@ -0,0 +1,87 @@
+{ stdenv, fetchFromGitHub, autoreconfHook, boost, db48, libevent, miniupnpc
+, openssl, pkgconfig, zeromq, zlib, unixtools, python3, makeWrapper, qtbase
+, qttools, qrencode, protobuf, libusb1, hidapi, wrapQtAppsHook, rapidcheck }:
+
+let
+  # Following "borrowed" from yubikey-manager-qt
+  qmlPath = qmlLib: "${qmlLib}/${qtbase.qtQmlPrefix}";
+
+  qml2ImportPath =
+    stdenv.lib.concatMapStringsSep ":" qmlPath [ qtbase.bin qrencode ];
+
+in with stdenv.lib;
+
+stdenv.mkDerivation rec {
+  pname = "particl-qt";
+
+  version = "0.18.1.4";
+
+  src = fetchFromGitHub {
+    owner = "particl";
+    repo = "particl-core";
+    rev = "v${version}";
+    sha256 = "1vih5z0zr83g662am52xyk043x2ix2lvvj1a1szc5q2wapl7r0k9";
+  };
+
+  nativeBuildInputs = [ pkgconfig autoreconfHook wrapQtAppsHook ];
+
+  buildInputs = [
+    openssl
+    db48
+    boost
+    zlib
+    miniupnpc
+    libevent
+    zeromq
+    unixtools.hexdump
+    makeWrapper
+    qtbase
+    qttools
+    qrencode
+    protobuf
+    libusb1
+    hidapi
+  ];
+
+  configureFlags = [
+    "--disable-bench"
+    "--with-boost-libdir=${boost.out}/lib"
+    "--with-gui=qt5"
+    "--enable-usbdevice=yes"
+    "--with-qt-bindir=${qtbase}/bin:${qttools}/bin:${qtbase.dev}/bin:${qttools.dev}/bin"
+  ] ++ optionals (!doCheck) [ "--disable-tests" "--disable-gui-tests" ];
+
+  checkInputs = [ rapidcheck python3 ];
+
+  # Always check during Hydra builds
+  doCheck = true;
+
+  # QT_PLUGIN_PATH needs to be set when executing QT, which is needed when testing Bitcoin's GUI.
+  # See also https://github.com/NixOS/nixpkgs/issues/24256
+  checkFlags = [
+    "LC_ALL=C.UTF-8"
+    "QT_PLUGIN_PATH=${qtbase}/${qtbase.qtPluginPrefix}"
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/particl-qt \
+      --set QML2_IMPORT_PATH "${qml2ImportPath}" \
+      --set QT_PLUGIN_PATH "${qtbase.bin}/${qtbase.qtPluginPrefix}"
+  '';
+
+  preCheck = "patchShebangs test";
+
+  enableParallelBuilding = true;
+
+  meta = {
+    description =
+      "Privacy-Focused Marketplace & Decentralized Application Platform";
+    longDescription = ''
+      An open source, decentralized privacy platform built for global person to person eCommerce.
+    '';
+    homepage = "https://particl.io/";
+    maintainers = with maintainers; [ demyanrogozhin ];
+    license = licenses.mit;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 52d50be25d8c..0e1decf47a7e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21767,6 +21767,7 @@ in
   polkadot = callPackage ../applications/blockchains/polkadot { };
 
   particl-core = callPackage ../applications/blockchains/particl/particl-core.nix { miniupnpc = miniupnpc_2; };
+  particl-qt = libsForQt5.callPackage ../applications/blockchains/particl/particl-qt.nix { miniupnpc = miniupnpc_2; };
 
   ### GAMES
 
