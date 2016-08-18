From: "Ram Kromberg" <ramkromberg@mail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unar: init at 1.10.1
Date: Thu, 18 Aug 2016 20:08:59 +0000
Message-ID: <17830.patch.b7d65054a3e4@nixpkgs.nixlore.dev>
In-Reply-To: <17830@nixpkgs.nixlore.dev>
References: <17830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17830/commits/b7d65054a3e4c7fede57a9c06c86b30c5292c356
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/archivers/unar/default.nix | 63 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/tools/archivers/unar/default.nix

diff --git a/pkgs/tools/archivers/unar/default.nix b/pkgs/tools/archivers/unar/default.nix
new file mode 100644
index 000000000000..520742a1b3c7
--- /dev/null
+++ b/pkgs/tools/archivers/unar/default.nix
@@ -0,0 +1,63 @@
+{ stdenv, fetchurl, gnustep, unzip, bzip2, zlib, icu, openssl }:
+
+stdenv.mkDerivation rec {
+  name = "${pname}-${version}";
+  pname = "unar";
+  version = "1.10.1";
+
+  src = fetchurl {
+    url = "http://unarchiver.c3.cx/downloads/${pname}${version}_src.zip";
+    sha256 = "0aq9zlar5vzr5qxphws8dm7ax60bsfsw77f4ciwa5dq5lla715j0";
+  };
+
+  buildInputs = [
+    gnustep.make unzip gnustep.base bzip2.dev
+    zlib.dev icu.dev openssl.dev
+  ];
+
+  postPatch = ''
+    substituteInPlace Makefile.linux \
+      --replace "CC = gcc" "CC=cc" \
+      --replace "CXX = g++" "CXX=c++" \
+      --replace "OBJCC = gcc" "OBJCC=cc" \
+      --replace "OBJCXX = g++" "OBJCXX=c++"
+
+    substituteInPlace ../UniversalDetector/Makefile.linux \
+      --replace "CC = gcc" "CC=cc" \
+      --replace "CXX = g++" "CXX=c++" \
+      --replace "OBJCC = gcc" "OBJCC=c" \
+      --replace "OBJCXX = g++" "OBJCXX=c++"
+  '';
+
+  makefile = "Makefile.linux";
+
+  sourceRoot = "./The Unarchiver/XADMaster";
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp lsar $out/bin
+    cp unar $out/bin
+
+    mkdir -p $out/share/man/man1
+    cp ../Extra/lsar.1 $out/share/man/man1
+    cp ../Extra/unar.1 $out/share/man/man1
+
+    mkdir -p $out/etc/bash_completion.d
+    cp ../Extra/lsar.bash_completion $out/etc/bash_completion.d/lsar
+    cp ../Extra/unar.bash_completion $out/etc/bash_completion.d/unar
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = http://unarchiver.c3.cx/unarchiver;
+    description = "An archive unpacker program";
+    longDescription = ''
+      The Unarchiver is an archive unpacker program with support for the popular \
+      zip, RAR, 7z, tar, gzip, bzip2, LZMA, XZ, CAB, MSI, NSIS, EXE, ISO, BIN, \
+      and split file formats, as well as the old Stuffit, Stuffit X, DiskDouble, \
+      Compact Pro, Packit, cpio, compress (.Z), ARJ, ARC, PAK, ACE, ZOO, LZH, \
+      ADF, DMS, LZX, PowerPacker, LBR, Squeeze, Crunch, and other old formats. 
+    '';
+    license = with licenses; [ lgpl21Plus ];
+    platforms = with platforms; linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0cbce62a5809..0d6e70e2d392 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4016,6 +4016,8 @@ in
 
   ugarit-manifest-maker = callPackage ../tools/backup/ugarit-manifest-maker { };
 
+  unar = callPackage ../tools/archivers/unar { stdenv = clangStdenv; };
+
   unarj = callPackage ../tools/archivers/unarj { };
 
   unshield = callPackage ../tools/archivers/unshield { };
