From: "Izorkin" <Izorkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dar: 2.5.14 -> 2.5.15
Date: Thu, 12 Jul 2018 14:42:50 +0000
Message-ID: <43418.patch.f7d6744cf86b@nixpkgs.nixlore.dev>
In-Reply-To: <43418@nixpkgs.nixlore.dev>
References: <43418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43418/commits/f7d6744cf86bb6b32bbbe6c2e9676f18609d6397
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/archivers/dar/default.nix | 29 ---------------------
 pkgs/tools/backup/dar/default.nix    | 39 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 +-
 3 files changed, 40 insertions(+), 30 deletions(-)
 delete mode 100644 pkgs/tools/archivers/dar/default.nix
 create mode 100644 pkgs/tools/backup/dar/default.nix

diff --git a/pkgs/tools/archivers/dar/default.nix b/pkgs/tools/archivers/dar/default.nix
deleted file mode 100644
index 315ef7272838..000000000000
--- a/pkgs/tools/archivers/dar/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ stdenv, fetchurl, zlib, bzip2, openssl, attr, lzo, libgcrypt, e2fsprogs, gpgme, xz }:
-
-with stdenv.lib;
-
-stdenv.mkDerivation rec {
-  version = "2.5.14";
-  name = "dar-${version}";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/dar/${name}-bis.tar.gz";
-    sha256 = "1sbd7n5mfqkwxy5rz2v8575y21j94ypwrpinizr3l2yy9pq49rx5";
-  };
-
-  buildInputs = [ zlib bzip2 openssl lzo libgcrypt gpgme xz ]
-    ++ optionals stdenv.isLinux [ attr e2fsprogs ];
-
-  configureFlags = [ "--disable-dar-static" ];
-
-  enableParallelBuilding = true;
-
-  hardeningDisable = [ "format" ];
-
-  meta = {
-    homepage = http://dar.linux.free.fr/;
-    description = "Disk ARchiver, allows backing up files into indexed archives";
-    maintainers = [ maintainers.viric ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/tools/backup/dar/default.nix b/pkgs/tools/backup/dar/default.nix
new file mode 100644
index 000000000000..99c0bd4a34ca
--- /dev/null
+++ b/pkgs/tools/backup/dar/default.nix
@@ -0,0 +1,39 @@
+{ stdenv, fetchurl, zlib, bzip2, openssl, attr, lzo, libgcrypt, e2fsprogs, gpgme, xz }:
+
+with stdenv.lib;
+
+stdenv.mkDerivation rec {
+  version = "2.5.15";
+  name = "dar-${version}";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/dar/${name}.tar.gz";
+    sha256 = "1h700i2k524w5rf5gr9yxl50ca5jwzqlkifay4ffcbhbkqln1n2q";
+  };
+
+  buildInputs = [ zlib bzip2 openssl lzo libgcrypt gpgme xz ]
+    ++ optionals stdenv.isLinux [ attr e2fsprogs ];
+
+  configureFlags = [
+    "--disable-birthtime"
+    "--disable-upx"
+    "--disable-dar-static"
+    "--disable-build-html"
+    "--enable-threadar"
+  ];
+
+  postInstall = ''
+    rm -r "$out"/share/dar # Disable html help
+  '';
+
+  enableParallelBuilding = true;
+
+  hardeningDisable = [ "format" ];
+
+  meta = {
+    homepage = http://dar.linux.free.fr;
+    description = "Disk ARchiver, allows backing up files into indexed archives";
+    maintainers = with maintainers; [ viric ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a52db70835ff..c7209eb497cf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1946,7 +1946,7 @@ with pkgs;
 
   daq = callPackage ../applications/networking/ids/daq { };
 
-  dar = callPackage ../tools/archivers/dar { };
+  dar = callPackage ../tools/backup/dar { };
 
   darkhttpd = callPackage ../servers/http/darkhttpd { };
 
