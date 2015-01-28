From: "Andrey Arapov" <arno@nixaid.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Adds a new package: ent - A Pseudorandom Number Sequence Test Program
Date: Wed, 28 Jan 2015 15:12:05 +0000
Message-ID: <6030.patch.c1da66ac105a@nixpkgs.nixlore.dev>
In-Reply-To: <6030@nixpkgs.nixlore.dev>
References: <6030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6030/commits/c1da66ac105ad484b7936209786989f7b17d063a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The program is useful for evaluating pseudorandom number generators
for encryption and statistical sampling applications, compression
algorithms, and other applications where the information density of a
file is of interest.

Official page http://www.fourmilab.ch/random/
---
 pkgs/tools/misc/ent/default.nix | 29 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/tools/misc/ent/default.nix

diff --git a/pkgs/tools/misc/ent/default.nix b/pkgs/tools/misc/ent/default.nix
new file mode 100644
index 000000000000..e95b0e733929
--- /dev/null
+++ b/pkgs/tools/misc/ent/default.nix
@@ -0,0 +1,29 @@
+{stdenv, fetchurl, unzip}:
+
+stdenv.mkDerivation rec {
+  name = "ent-1.1";
+
+  src = fetchurl {
+    url = "http://www.fourmilab.ch/random/random.zip";
+    sha256 = "1v39jlj3lzr5f99avzs2j2z6anqqd64bzm1pdf6q84a5n8nxckn1";
+  };
+
+  # a workaround in order to avoid 'unpacker appears to have 
+  #  produced no directories' in case when the archive doesn't 
+  # have a subdirectory
+  setSourceRoot = "sourceRoot=`pwd`";
+
+  buildInputs = [ unzip ];
+
+  installPhase = ''
+    # Install ent binary
+    mkdir -p $out/bin
+    cp ent $out/bin
+  '';
+
+  meta = {
+    description = "A Pseudorandom Number Sequence Test Program";
+    homepage = http://www.fourmilab.ch/random/;
+    platforms = stdenv.lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 37854396574e..dc1ed46011b8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -725,6 +725,8 @@ let
 
   enca = callPackage ../tools/text/enca { };
 
+  ent = callPackage ../tools/misc/ent { };
+
   fasd = callPackage ../tools/misc/fasd { };
 
   fop = callPackage ../tools/typesetting/fop { };
