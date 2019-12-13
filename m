From: "Dirk-Willem van Gulik" <dirkx@webweaving.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] RedWax (http://redwax.eu/) packages addded. Not yet with final/relaesed version numbers.
Date: Fri, 13 Dec 2019 20:43:36 +0000
Message-ID: <75619.patch.f0f7311717dd@nixpkgs.nixlore.dev>
In-Reply-To: <75619@nixpkgs.nixlore.dev>
References: <75619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75619/commits/f0f7311717dd8c2c65648918200d92490874eb95
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++++
 .../http/apache-modules/mod_ca/default.nix    | 29 +++++++++++++++++++
 .../http/apache-modules/mod_crl/default.nix   | 24 +++++++++++++++
 .../http/apache-modules/mod_csr/default.nix   | 26 +++++++++++++++++
 .../http/apache-modules/mod_ocsp/default.nix  | 27 +++++++++++++++++
 .../apache-modules/mod_pkcs12/default.nix     | 27 +++++++++++++++++
 .../http/apache-modules/mod_scep/default.nix  | 26 +++++++++++++++++
 .../http/apache-modules/mod_spkac/default.nix | 26 +++++++++++++++++
 .../apache-modules/mod_timestamp/default.nix  | 26 +++++++++++++++++
 pkgs/top-level/all-packages.nix               | 18 ++++++++++++
 10 files changed, 235 insertions(+)
 create mode 100644 pkgs/servers/http/apache-modules/mod_ca/default.nix
 create mode 100644 pkgs/servers/http/apache-modules/mod_crl/default.nix
 create mode 100644 pkgs/servers/http/apache-modules/mod_csr/default.nix
 create mode 100644 pkgs/servers/http/apache-modules/mod_ocsp/default.nix
 create mode 100644 pkgs/servers/http/apache-modules/mod_pkcs12/default.nix
 create mode 100644 pkgs/servers/http/apache-modules/mod_scep/default.nix
 create mode 100644 pkgs/servers/http/apache-modules/mod_spkac/default.nix
 create mode 100644 pkgs/servers/http/apache-modules/mod_timestamp/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index fd7d8e314c34..1d466bb55e48 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1736,6 +1736,12 @@
     githubId = 11946442;
     name = "Dipin Hora";
   };
+  dirkx= {
+    email = "dirkx@webweaving.org";
+    github = "dirkx";
+    githubId = 392583;
+    name = "Dirk-Willem van Gulik";
+  };
   disassembler = {
     email = "disasm@gmail.com";
     github = "disassembler";
diff --git a/pkgs/servers/http/apache-modules/mod_ca/default.nix b/pkgs/servers/http/apache-modules/mod_ca/default.nix
new file mode 100644
index 000000000000..753af1be9452
--- /dev/null
+++ b/pkgs/servers/http/apache-modules/mod_ca/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchsvn, gnused, coreutils, pkgconfig, apacheHttpd, openssl, openldap }:
+
+stdenv.mkDerivation rec {
+ name = "mod_ca";
+
+ meta = with stdenv.lib; {
+    homepage = "https://redwax.eu";
+    description = "RedWax CA service modules.";
+    license = licenses.asl20;
+    # platforms = [ platforms.linux platforms.darwin ];
+    maintainers = with maintainers; [ dirkx ];
+ };
+
+ src = fetchsvn {
+   url = "https://source.redwax.eu/svn/redwax/rs/mod_ca/trunk";
+   sha256 = "0llyx7wwdmw2pychg5396whzvfdvrk6q3kd25sw0fciwbw0hrr99";
+ };
+
+ buildInputs = [ gnused coreutils pkgconfig apacheHttpd openssl openldap ];
+
+ configurePlatforms = [];
+ configureFlags = [
+       "--with-apxs=${apacheHttpd.dev}/bin/apxs"
+	];
+
+ installPhase = "make INCLUDEDIR=$out/include LIBEXECDIR=$out/libexec install";
+}
+
+
diff --git a/pkgs/servers/http/apache-modules/mod_crl/default.nix b/pkgs/servers/http/apache-modules/mod_crl/default.nix
new file mode 100644
index 000000000000..a281cab70a0c
--- /dev/null
+++ b/pkgs/servers/http/apache-modules/mod_crl/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchsvn, gnused, coreutils, pkgconfig, apacheHttpd, openssl, openldap, mod_ca, apr, aprutil }:
+
+stdenv.mkDerivation rec {
+ name = "mod_crl";
+
+ meta = with stdenv.lib; {
+    homepage = "https://redwax.eu";
+    description = "RedWax CA service module to handle Certificate Revocation Lists.";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ dirkx ];
+ };
+
+ src = fetchsvn {
+   url = "https://source.redwax.eu/svn/redwax/rs/mod_crl/trunk";
+   sha256 = "0z9pvv8c10w9rrm29i1zn4vmvxnj525f9xpyy6pyrn26ijbs91qv";
+ };
+ buildInputs = [ mod_ca gnused coreutils pkgconfig apacheHttpd apr aprutil openssl openldap ];
+
+ configurePlatforms = [];
+ configureFlags = [
+       "--with-apxs=${apacheHttpd.dev}/bin/apxs"
+	];
+ installPhase = "make INCLUDEDIR=$out/include LIBEXECDIR=$out/libexec install";
+}
diff --git a/pkgs/servers/http/apache-modules/mod_csr/default.nix b/pkgs/servers/http/apache-modules/mod_csr/default.nix
new file mode 100644
index 000000000000..27d52d2e64b7
--- /dev/null
+++ b/pkgs/servers/http/apache-modules/mod_csr/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchsvn, gnused, coreutils, pkgconfig, apacheHttpd, openssl, openldap, apr, aprutil, mod_ca }:
+
+stdenv.mkDerivation rec {
+ name = "mod_csr";
+
+ meta = with stdenv.lib; {
+    homepage = "https://redwax.eu";
+    description = "RedWax CA service module to handle Certificate Signing Requests.";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ dirkx ];
+ };
+ src = fetchsvn {
+   url = "https://source.redwax.eu/svn/redwax/rs/mod_csr/trunk";
+   sha256 = "07fnswqxlv40kbj35vqhimk2qhwm01lky7y7z302hc1h14x2cn9z";
+ };
+ buildInputs = [ mod_ca gnused coreutils pkgconfig apacheHttpd apr aprutil openssl openldap ];
+
+ configurePlatforms = [];
+ configureFlags = [
+       "--with-apxs=${apacheHttpd.dev}/bin/apxs"
+	];
+
+ installPhase = "make INCLUDEDIR=$out/include LIBEXECDIR=$out/libexec install";
+}
+
+
diff --git a/pkgs/servers/http/apache-modules/mod_ocsp/default.nix b/pkgs/servers/http/apache-modules/mod_ocsp/default.nix
new file mode 100644
index 000000000000..ba55efc2eaf8
--- /dev/null
+++ b/pkgs/servers/http/apache-modules/mod_ocsp/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchsvn, gnused, coreutils, pkgconfig, apacheHttpd, openssl, openldap, apr, aprutil, mod_ca }:
+with import <nixpkgs> {};
+
+stdenv.mkDerivation rec {
+ name = "mod_ocsp";
+
+ meta = with stdenv.lib; {
+    homepage = "https://redwax.eu";
+    description = "RedWax CA service modules of OCSP Online Certificate Validation";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ dirkx ];
+ };
+
+ src = fetchsvn {
+   url = "https://source.redwax.eu/svn/redwax/rs/mod_ocsp/trunk";
+   sha256 = "1qai3gcq3mdxqlycd3yns1p2kz0lbwl43573cr98hmrmgwzbwy9c";
+ };
+ buildInputs = [ mod_ca gnused coreutils pkgconfig apacheHttpd apr aprutil openssl openldap ];
+
+ configurePlatforms = [];
+ configureFlags = [
+       "--with-apxs=${apacheHttpd.dev}/bin/apxs"
+	];
+ installPhase = "make INCLUDEDIR=$out/include LIBEXECDIR=$out/libexec install";
+}
+
+
diff --git a/pkgs/servers/http/apache-modules/mod_pkcs12/default.nix b/pkgs/servers/http/apache-modules/mod_pkcs12/default.nix
new file mode 100644
index 000000000000..3319f1397218
--- /dev/null
+++ b/pkgs/servers/http/apache-modules/mod_pkcs12/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchsvn, gnused, coreutils, pkgconfig, apacheHttpd, openssl, openldap, apr, aprutil, mod_ca }:
+
+stdenv.mkDerivation rec {
+ name = "mod_pkcs12";
+
+ meta = with stdenv.lib; {
+    homepage = "https://redwax.eu";
+    description = "RedWax CA service modules for PKCS#12 format files";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ dirkx ];
+ };
+
+ src = fetchsvn {
+   url = "https://source.redwax.eu/svn/redwax/rs/mod_pkcs12/trunk";
+   sha256 = "0ph88f3n0x7fdxdgv9vbmxxij7hy3gipf96vbp4546b9zr2fs6b8";
+ };
+
+ buildInputs = [ mod_ca gnused coreutils pkgconfig apacheHttpd apr aprutil openssl openldap ];
+
+ configurePlatforms = [];
+ configureFlags = [
+       "--with-apxs=${apacheHttpd.dev}/bin/apxs"
+	];
+ installPhase = "make INCLUDEDIR=$out/include LIBEXECDIR=$out/libexec install";
+}
+
+
diff --git a/pkgs/servers/http/apache-modules/mod_scep/default.nix b/pkgs/servers/http/apache-modules/mod_scep/default.nix
new file mode 100644
index 000000000000..292887d1d870
--- /dev/null
+++ b/pkgs/servers/http/apache-modules/mod_scep/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchsvn, gnused, coreutils, pkgconfig, apacheHttpd, openssl, openldap , apr, aprutil, mod_ca}:
+
+stdenv.mkDerivation rec {
+ name = "mod_scep";
+
+ meta = with stdenv.lib; {
+    homepage = "https://redwax.eu";
+    description = "RedWax CA service modules for SCEP (Automatic ceritifcate issue/renewal)";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ dirkx ];
+ };
+
+ src = fetchsvn {
+   url = "https://source.redwax.eu/svn/redwax/rs/mod_scep/trunk";
+   sha256 = "0b5np7mbfbczi8vmil9gy5rlh268idmz7p053rwy90v26y6wd8vv";
+ };
+ buildInputs = [ mod_ca gnused coreutils pkgconfig apacheHttpd apr aprutil openssl openldap ];
+
+ configurePlatforms = [];
+ configureFlags = [
+       "--with-apxs=${apacheHttpd.dev}/bin/apxs"
+	];
+ installPhase = "make INCLUDEDIR=$out/include LIBEXECDIR=$out/libexec install";
+}
+
+
diff --git a/pkgs/servers/http/apache-modules/mod_spkac/default.nix b/pkgs/servers/http/apache-modules/mod_spkac/default.nix
new file mode 100644
index 000000000000..74fc0fb43f00
--- /dev/null
+++ b/pkgs/servers/http/apache-modules/mod_spkac/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchsvn, gnused, coreutils, pkgconfig, apacheHttpd, openssl, openldap , apr, aprutil, mod_ca}:
+
+stdenv.mkDerivation rec {
+ name = "mod_spkac";
+
+ meta = with stdenv.lib; {
+    homepage = "https://redwax.eu";
+    description = "RedWax CA service module for handling the Netscape keygen requests. ";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ dirkx ];
+ };
+
+ src = fetchsvn {
+   url = "https://source.redwax.eu/svn/redwax/rs/mod_spkac/trunk";
+   sha256 = "0m9l30pa552jnrjrngk2k60sdqi7b8bsaiiz777bxxrxvaw5fyij";
+ };
+ buildInputs = [ mod_ca gnused coreutils pkgconfig apacheHttpd apr aprutil openssl openldap ];
+
+ configurePlatforms = [];
+ configureFlags = [
+       "--with-apxs=${apacheHttpd.dev}/bin/apxs"
+	];
+ installPhase = "make INCLUDEDIR=$out/include LIBEXECDIR=$out/libexec install";
+}
+
+
diff --git a/pkgs/servers/http/apache-modules/mod_timestamp/default.nix b/pkgs/servers/http/apache-modules/mod_timestamp/default.nix
new file mode 100644
index 000000000000..aec2cb642461
--- /dev/null
+++ b/pkgs/servers/http/apache-modules/mod_timestamp/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchsvn, gnused, coreutils, pkgconfig, apacheHttpd, openssl, openldap, apr, aprutil, mod_ca}:
+
+stdenv.mkDerivation rec {
+ name = "mod_timestamp";
+
+ meta = with stdenv.lib; {
+    homepage = "https://redwax.eu";
+    description = "RedWax CA service module for issuing signed timestamps.";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ dirkx ];
+ };
+
+ src = fetchsvn {
+   url = "https://source.redwax.eu/svn/redwax/rs/mod_timestamp/trunk";
+   sha256 = "1gdd3vq4w8d6ppkwavpj6q1z21wmyzvjfb2sg2dkbkz1rs2bgfcx";
+ };
+ buildInputs = [ mod_ca gnused coreutils pkgconfig apacheHttpd apr aprutil openssl openldap ];
+
+ configurePlatforms = [];
+ configureFlags = [
+       "--with-apxs=${apacheHttpd.dev}/bin/apxs"
+	];
+installPhase = "make INCLUDEDIR=$out/include LIBEXECDIR=$out/libexec install";
+}
+
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fe1ebed12f2a..b5ed91180808 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14864,6 +14864,16 @@ in
     inherit apacheHttpd;
 
     mod_auth_mellon = callPackage ../servers/http/apache-modules/mod_auth_mellon { };
+ 
+    # Redwax collection 
+    mod_ca = callPackage ../servers/http/apache-modules/mod_ca { };
+    mod_crl = callPackage ../servers/http/apache-modules/mod_crl { };
+    mod_csr = callPackage ../servers/http/apache-modules/mod_csr { };
+    mod_ocsp = callPackage ../servers/http/apache-modules/mod_ocsp{ };
+    mod_scep = callPackage ../servers/http/apache-modules/mod_scep { };
+    mod_pkcs12= callPackage ../servers/http/apache-modules/mod_pkcs12 { };
+    mod_spkac= callPackage ../servers/http/apache-modules/mod_spkac { };
+    mod_timestamp = callPackage ../servers/http/apache-modules/mod_timestamp { };
 
     mod_dnssd = callPackage ../servers/http/apache-modules/mod_dnssd { };
 
@@ -15127,6 +15137,14 @@ in
   mod_fastcgi = pkgs.apacheHttpdPackages.mod_fastcgi;
   mod_python = pkgs.apacheHttpdPackages.mod_python;
   mod_wsgi = pkgs.apacheHttpdPackages.mod_wsgi;
+  mod_ca = pkgs.apacheHttpdPackages.mod_ca;
+  mod_crl = pkgs.apacheHttpdPackages.mod_crl;
+  mod_csr = pkgs.apacheHttpdPackages.mod_csr;
+  mod_ocsp = pkgs.apacheHttpdPackages.mod_ocsp;
+  mod_scep = pkgs.apacheHttpdPackages.mod_scep;
+  mod_spkac = pkgs.apacheHttpdPackages.mod_spkac;
+  mod_pkcs12 = pkgs.apacheHttpdPackages.mod_pkcs12;
+  mod_timestamp= pkgs.apacheHttpdPackages.mod_timestamp;
 
   inherit (callPackages ../servers/mpd { })
     mpd mpd-small mpdWithFeatures;
