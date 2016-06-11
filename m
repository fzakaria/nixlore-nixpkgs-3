From: "Sean Lee" <freshdried@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qlcplus: init at 4.10.4
Date: Sat, 11 Jun 2016 12:59:21 +0000
Message-ID: <16141.patch.846ebae285fc@nixpkgs.nixlore.dev>
In-Reply-To: <16141@nixpkgs.nixlore.dev>
References: <16141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16141/commits/846ebae285fcc8f2353a7cc3c6d8053cc337d51d
X-GitHub-Login: sleexyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/qlcplus/default.nix | 41 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  1 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/applications/misc/qlcplus/default.nix

diff --git a/pkgs/applications/misc/qlcplus/default.nix b/pkgs/applications/misc/qlcplus/default.nix
new file mode 100644
index 000000000000..8611ead24ab7
--- /dev/null
+++ b/pkgs/applications/misc/qlcplus/default.nix
@@ -0,0 +1,41 @@
+{ stdenv, fetchurl, pkgconfig, ccache, makeWrapper, qmake4Hook, qt4, libftdi1, alsaLib, libudev, libusb}:
+
+stdenv.mkDerivation rec {
+  name = "qlcplus-${version}";
+  version = "4.10.4";
+
+  src = fetchurl {
+    url = "http://www.qlcplus.org/downloads/${version}/qlcplus_${version}.tar.gz";
+    sha256 = "0khwv6bgjllci56g4khzmqkmhhvz5rmr93466qyvnqrcxvn5mdql";
+  };
+
+  preConfigure = ''
+    substituteInPlace ./variables.pri \
+      --replace "INSTALLROOT += /usr" "INSTALLROOT = $out"
+  '';
+
+  buildInputs = [ ccache libudev pkgconfig libftdi1 qmake4Hook makeWrapper qt4 alsaLib libusb ];
+
+  qmakeFlags = [ 
+    "QMAKE_CXXFLAGS+=-Wno-error=unused-variable"
+  ];
+  
+  dontAddPrefix = true;
+  installFlags = [ "INSTALL_ROOT=/" ];
+
+
+  postFixup= ''
+    wrapProgram $out/bin/qlcplus \
+      --prefix LD_LIBRARY_PATH : $out/lib
+    wrapProgram $out/bin/qlcplus-fixtureeditor \
+      --prefix LD_LIBRARY_PATH : $out/lib
+  '';
+
+  meta = {
+    description = "The open DMX lighting desk software for controlling professional lighting fixtures";
+    homepage = http://www.qlcplus.org;
+    license = stdenv.lib.licenses.asl20;
+    maintainers = with stdenv.lib.maintainers; [ sleexyz ];
+    platforms = with stdenv.lib.platforms; linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1cdebf913839..541081f1830d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8792,6 +8792,7 @@ in
     });
 
   };
+  qlcplus = callPackage ../applications/misc/qlcplus { };
 
   qtEnv = qt5.env;
   qt5Full = qt5.full;
