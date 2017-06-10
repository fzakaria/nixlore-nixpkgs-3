From: =?utf-8?q?Tomasz_Czy=C5=BC?= <tomasz.czyz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toggl: init at 7.4.45
Date: Sat, 10 Jun 2017 22:51:50 +0000
Message-ID: <26510.patch.35fa2606427e@nixpkgs.nixlore.dev>
In-Reply-To: <26510@nixpkgs.nixlore.dev>
References: <26510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26510/commits/35fa2606427e20f9a2429a1c8f36dc3954296acb
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/toggl/default.nix     | 51 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/misc/toggl/default.nix

diff --git a/pkgs/misc/toggl/default.nix b/pkgs/misc/toggl/default.nix
new file mode 100644
index 000000000000..1551bbaf3aa2
--- /dev/null
+++ b/pkgs/misc/toggl/default.nix
@@ -0,0 +1,51 @@
+{ qtbase, poco, fetchFromGitHub, stdenv, makeQtWrapper, perl, readline,
+  qtx11extras, qtwebkit, qmakeHook ,uncrustify, libXScrnSaver, scrnsaverproto }:
+stdenv.mkDerivation {
+  name = "toggl";
+  buildInputs = [qtbase poco perl readline qtwebkit qtx11extras uncrustify libXScrnSaver scrnsaverproto];
+  nativeBuiltInputs = [makeQtWrapper];
+  src = fetchFromGitHub {
+    repo = "toggldesktop";
+    owner = "toggl";
+    sha256="0x9iivb6ixvb4rc5h22pyqvgh3jy7114pijp87n8yyw209ahz690";
+    rev="v7.4.45";
+  };
+  enableParallelBuilding=true;
+  installFlags=["INSTALL_ROOT=$(out)"];
+  qmakeFlags=["PREFIX=/"];
+  prePatch = ''
+    sed -i 's@/usr/local/bin/@@' ./third_party/Xcode-formatter/CodeFormatter/scripts/formatAllSources.sh
+  '';
+  preBuild = ''
+    command -v perl
+    export POCO_ODBC_LIB=${poco}/lib
+    make deps
+  '';
+  postFixup=''
+    wrapQtProgram $out/bin/*
+  '';
+  installPhase = ''
+    # copied some parts from src/ui/linux/package.sh
+
+    mkdir -p $out/bin $out/lib $out/platforms $out/imageformats $out/iconengines
+    cp src/ui/linux/README $out/
+    cp third_party/bugsnag-qt/build/release/libbugsnag-qt.so.1 $out/lib
+
+    cp third_party/poco/lib/Linux/x86_64/libPocoCrypto.so.31 $out/lib
+    cp third_party/poco/lib/Linux/x86_64/libPocoData.so.31 $out/lib
+    cp third_party/poco/lib/Linux/x86_64/libPocoDataSQLite.so.31 $out/lib
+    cp third_party/poco/lib/Linux/x86_64/libPocoFoundation.so.31 $out/lib
+    cp third_party/poco/lib/Linux/x86_64/libPocoJSON.so.31 $out/lib
+    cp third_party/poco/lib/Linux/x86_64/libPocoNet.so.31 $out/lib
+    cp third_party/poco/lib/Linux/x86_64/libPocoNetSSL.so.31 $out/lib
+    cp third_party/poco/lib/Linux/x86_64/libPocoUtil.so.31 $out/lib
+    cp third_party/poco/lib/Linux/x86_64/libPocoXML.so.31 $out/lib
+
+    cp src/ui/linux/TogglDesktop/build/release/TogglDesktop $out/bin/
+
+    cp src/ui/linux/TogglDesktop.sh $out/bin
+    
+    cp third_party/openssl/libssl.so.1.0.0 $out/lib/
+    cp third_party/openssl/libcrypto.so.1.0.0 $out/lib/
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8844fdd3f8b3..6bfc94cd2e64 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18907,6 +18907,8 @@ with pkgs;
 
   aucdtect = callPackage ../tools/audio/aucdtect { };
 
+  toggl = libsForQt5.callPackage ../misc/toggl { };
+
   togglesg-download = callPackage ../tools/misc/togglesg-download { };
 
   discord = callPackage ../applications/networking/instant-messengers/discord { };
