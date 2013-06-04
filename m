From: "Christophe Raffalli" <raffalli@univ-savoie.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Added heimdal 1.5.2, keeping version 1.3.3
Date: Tue, 04 Jun 2013 18:55:48 +0000
Message-ID: <590.patch.da791b76901e@nixpkgs.nixlore.dev>
In-Reply-To: <590@nixpkgs.nixlore.dev>
References: <590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590/commits/da791b76901e2feb02a42ab0df1473db97097f5c
X-GitHub-Login: craff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/kerberos/heimdal-1.5.2.nix      | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  8 ++++--
 2 files changed, 33 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/libraries/kerberos/heimdal-1.5.2.nix

diff --git a/pkgs/development/libraries/kerberos/heimdal-1.5.2.nix b/pkgs/development/libraries/kerberos/heimdal-1.5.2.nix
new file mode 100644
index 000000000000..19d4a7893f22
--- /dev/null
+++ b/pkgs/development/libraries/kerberos/heimdal-1.5.2.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchurl, openldap, readline, db4, openssl, cyrus_sasl, sqlite} :
+
+stdenv.mkDerivation rec {
+  name = "heimdal-1.5.2";
+
+  src = fetchurl {
+    urls = [
+      "http://www.h5l.org/dist/src/${name}.tar.gz"
+      "http://ftp.pdc.kth.se/pub/heimdal/src/${name}.tar.gz"
+    ];
+    sha256 = "22603f282f31173533b939d289f3374258aa1ccccbe51ee088d7568d321279ec";
+  };
+
+  ## ugly, X should be made an option
+  configureFlags = [
+    "--with-openldap=${openldap}"
+    "--with-sqlite3=${sqlite}"
+    "--without-x"
+  ];
+  # dont succeed with --libexec=$out/sbin, so
+  postInstall = ''
+    mv $out/libexec/* $out/sbin/
+    rmdir $out/libexec
+  '';
+
+  propagatedBuildInputs = [ readline db4 openssl openldap cyrus_sasl sqlite];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 624539ba7f10..babbad9109b8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4087,13 +4087,17 @@ let
   gwenhywfar = callPackage ../development/libraries/gwenhywfar { };
 
   # TODO : Add MIT Kerberos and let admin choose.
-  kerberos = heimdal;
+  kerberos = heimdal_1_5_2;
+
+  heimdal = heimdal_1_5_2;
 
   harfbuzz = callPackage ../development/libraries/harfbuzz { };
 
   hawknl = callPackage ../development/libraries/hawknl { };
 
-  heimdal = callPackage ../development/libraries/kerberos/heimdal.nix { };
+  heimdal_1_3_3 = callPackage ../development/libraries/kerberos/heimdal.nix { };
+
+  heimdal_1_5_2 = callPackage ../development/libraries/kerberos/heimdal-1.5.2.nix { };
 
   herqq = callPackage ../development/libraries/herqq { };
 
