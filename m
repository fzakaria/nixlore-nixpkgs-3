From: "Scriptkiddi" <fritz@otlinghaus.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tsduck: init at 3.19-1520
Date: Mon, 20 Jan 2020 20:18:01 +0000
Message-ID: <78131.patch.fc36de4a3dab@nixpkgs.nixlore.dev>
In-Reply-To: <78131@nixpkgs.nixlore.dev>
References: <78131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78131/commits/fc36de4a3dab781562694a1897d45bca7389764f
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/video/tsduck/default.nix | 64 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/tools/video/tsduck/default.nix

diff --git a/pkgs/tools/video/tsduck/default.nix b/pkgs/tools/video/tsduck/default.nix
new file mode 100644
index 000000000000..fa95cc58f2b1
--- /dev/null
+++ b/pkgs/tools/video/tsduck/default.nix
@@ -0,0 +1,64 @@
+{ stdenv, fetchFromGitHub, fetchurl, makeWrapper
+, dtapi, curl, linuxHeaders }:
+
+stdenv.mkDerivation rec {
+  pname = "tsduck";
+  version = "3.19-1520";
+
+  src = fetchFromGitHub {
+    owner = "tsduck";
+    repo = "tsduck";
+    rev = "v${version}";
+    sha256 = "1w7qq4hjk144dwqhfrkbf7qgz1i8pf8z8phyk9gwc4yd9i5rx8an";
+  };
+
+  postPatch = ''
+    patchShebangs .
+
+    # Provide patched dtapi
+    mkdir -p dektec/LinuxSDK/DTAPI
+    cp -r ${dtapi}/* dektec/LinuxSDK/DTAPI/
+
+    # Disable automatic downloading or unpacking of dtapi
+    sed -i 's/^dtapi:.*/dtapi:/g' dektec/Makefile
+  '';
+
+  buildInputs = [ curl linuxHeaders ];
+  nativeBuildInputs = [ curl makeWrapper ]; # Makefile calls curl-config
+
+  makeFlags = [
+    # Disable smartcard support, removes pcsc-lite dependency
+    "NOPCSC=1"
+    # Yes, it will not find it otherwise
+    "LDFLAGS_EXTRA=${dtapi}/Lib/GCC5.1_CXX11_ABI1/DTAPI64.o"
+  ];
+
+  installFlags = [ "SYSROOT=$(out)" ];
+
+  postInstall = ''
+    # Some LSB stuff
+    rm -r $out/etc/security
+
+    # /usr
+    mv $out/usr/* $out
+    rmdir $out/usr
+
+    # non-executables in bin
+    mkdir $out/lib
+    mv $out/bin/*.so $out/bin/*.xml $out/bin/*.names $out/lib
+
+    # Wrap to add lib to search path
+    for prog in $out/bin/*; do
+      wrapProgram "$prog" \
+        --prefix LD_LIBRARY_PATH : "$out/lib" \
+        --prefix TSPLUGINS_PATH : "$out/lib"
+    done
+  '';
+
+  meta = with stdenv.lib; {
+    description = "An extensible toolkit for MPEG/DVB transport streams";
+    homepage = "https://tsduck.io/";
+    license = with licenses; [ bsd2 ];
+    maintainers = with maintainers; [ Scriptkiddi ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 32e5ff8e9dc7..d9a20296d5d4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3380,6 +3380,8 @@ in
 
   trompeloeil = callPackage ../development/libraries/trompeloeil { };
 
+  tsduck = callPackage ../tools/video/tsduck { };
+
   uudeview = callPackage ../tools/misc/uudeview { };
 
   uutils-coreutils = callPackage ../tools/misc/uutils-coreutils {
