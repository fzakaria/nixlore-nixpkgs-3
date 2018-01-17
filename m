From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ncbi-blast: init at 2.7.1
Date: Wed, 17 Jan 2018 00:36:55 +0000
Message-ID: <33961.patch.48e311c6bdaa@nixpkgs.nixlore.dev>
In-Reply-To: <33961@nixpkgs.nixlore.dev>
References: <33961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33961/commits/48e311c6bdaa6acb1c50ac982dbc684058d50afd
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/biology/ncbi-blast/default.nix    | 64 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/applications/science/biology/ncbi-blast/default.nix

diff --git a/pkgs/applications/science/biology/ncbi-blast/default.nix b/pkgs/applications/science/biology/ncbi-blast/default.nix
new file mode 100644
index 000000000000..32104cc86dbf
--- /dev/null
+++ b/pkgs/applications/science/biology/ncbi-blast/default.nix
@@ -0,0 +1,64 @@
+{ stdenv, fetchurl, substitute-paths
+, bash, coreutils, diffutils, findutils, gawk, glibc, gnugrep, gnutar
+, lmdb
+}:
+
+with stdenv.lib; let
+  path = makeBinPath [
+    bash coreutils diffutils findutils gawk glibc.bin gnugrep gnutar
+  ];
+in stdenv.mkDerivation rec {
+  name = "ncbi-blast-${version}";
+  version = "2.7.1";
+
+  src = fetchurl {
+    url = "ftp://ftp.ncbi.nlm.nih.gov/blast/executables/blast+/${version}/${name}+-src.tar.gz";
+    sha256 = "1jlq0afxxgczpp35k6mxh8mn4jzq7vqcnaixk166sfj10wq8v9qh";
+  };
+
+  nativeBuildInputs = [ substitute-paths ];
+
+  buildInputs = [ lmdb ];
+
+  sourceRoot = "${name}+-src/c++";
+
+  postPatch = ''
+    find scripts -name '*.sh' \
+      -exec fgrep -q PATH=/bin:/usr/bin {} \; \
+      -exec sed -e 's,^ *PATH=/bin:/usr/bin,#&,' -i {} \;
+
+    find . -type f -exec substitute-paths -p ${path} {} +
+    sed -i src/build-system/configure scripts/common/impl/if_diff.sh \
+      -e 's#=/bin/#=${coreutils}/bin/#'
+
+    configureScript=$(pwd)/configure
+
+    unset AR
+  '';
+
+  configureFlags = [ "--with-dll" ];
+
+  preBuild = ''
+    cd ReleaseMT/build
+  '';
+
+  NCBICXX_RECONF_POLICY = "warn"; # Ignore the changes made in postPatch.
+
+  makeFlags = [ "all_r" ];
+
+  installPhase = ''
+    mkdir -p $out
+    cp -a ../bin ../lib $out
+  '';
+
+  enableParallelBuilding = true;
+  hardeningDisable = [ "format" ];
+
+  meta = {
+    description = "Basic local alignment search tool";
+    homepage = https://blast.ncbi.nlm.nih.gov/Blast.cgi;
+    license = licenses.publicDomain;
+    maintainers = [ maintainers.orivej ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7a6711f4dc37..506f2cabd58b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18926,6 +18926,8 @@ with pkgs;
 
   minc-tools = callPackage ../applications/science/biology/minc-tools { };
 
+  ncbi-blast = callPackage ../applications/science/biology/ncbi-blast { };
+
   ncbi_tools = callPackage ../applications/science/biology/ncbi-tools { };
 
   paml = callPackage ../applications/science/biology/paml { };
