From: "Michiel Leenaars" <michiel@staff.isoc.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] softhsm: init at 2.0.0
Date: Fri, 18 Dec 2015 00:25:59 +0000
Message-ID: <11800.patch.c3f908277c0e@nixpkgs.nixlore.dev>
In-Reply-To: <11800@nixpkgs.nixlore.dev>
References: <11800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11800/commits/c3f908277c0e8b9e7b65d59b7fb02c3d25ca3fcf
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/softhsm/default.nix | 30 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/tools/security/softhsm/default.nix

diff --git a/pkgs/tools/security/softhsm/default.nix b/pkgs/tools/security/softhsm/default.nix
new file mode 100644
index 000000000000..b067f70a9e3f
--- /dev/null
+++ b/pkgs/tools/security/softhsm/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchurl, unzip, botan }:
+
+stdenv.mkDerivation rec {
+
+  name = "softhsm-${version}";
+  majorVersion = "2";
+  version = "${majorVersion}.0.0";
+
+  src = fetchurl {
+    url = "https://dist.opendnssec.org/source/${name}.tar.gz";
+    sha256 = "eae8065f6c472af24f4c056d6728edda0fd34306f41a818697f765a6a662338d";
+  };
+
+  configureFlags = [
+    "--with-crypto-backend=botan"
+    "--with-botan=${botan}"
+    "--sysconfdir=$out/etc"
+    "--localstatedir=$out/var"
+    ];
+
+  buildInputs = [ botan];
+
+  meta = {
+    homepage = https://www.opendnssec.org/softhsm/;
+    description = "cryptographic store accessible through a PKCS #11 interface";
+    license = stdenv.lib.licenses.bsd;
+    maintainers = with stdenv.lib.maintainers; [];
+    platforms = with stdenv.lib.platforms; all; 
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7de5ad294a35..cc7f2b2fa9a5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3068,6 +3068,8 @@ let
 
   snort = callPackage ../applications/networking/ids/snort { };
 
+  softhsm = callPackage ../tools/security/softhsm { };
+
   solr = callPackage ../servers/search/solr { };
 
   solvespace = callPackage ../applications/graphics/solvespace { };
