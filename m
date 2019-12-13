From: "Dirk-Willem van Gulik" <dirkx@webweaving.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix for 0.2.1 & cover wider range of OpenSSL versions.
Date: Fri, 13 Dec 2019 20:43:37 +0000
Message-ID: <75619.patch.b4b151ef5386@nixpkgs.nixlore.dev>
In-Reply-To: <75619@nixpkgs.nixlore.dev>
References: <75619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75619/commits/b4b151ef5386e526da19bd1f776c6845f048f3e1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../http/apache-modules/mod_ca/default.nix    | 29 +++++---
 .../http/apache-modules/mod_crl/default.nix   | 13 ++--
 .../http/apache-modules/mod_csr/default.nix   | 16 +++--
 .../mod_csr/openssl_setter_compat.h           | 66 +++++++++++++++++++
 .../http/apache-modules/mod_ocsp/default.nix  | 30 ++++++---
 .../apache-modules/mod_pkcs12/default.nix     | 27 +++++---
 .../http/apache-modules/mod_scep/default.nix  | 31 ++++++---
 .../mod_scep/openssl_setter_compat.h          | 66 +++++++++++++++++++
 .../http/apache-modules/mod_spkac/default.nix | 29 +++++---
 .../apache-modules/mod_timestamp/default.nix  | 28 +++++---
 10 files changed, 274 insertions(+), 61 deletions(-)
 create mode 100644 pkgs/servers/http/apache-modules/mod_csr/openssl_setter_compat.h
 create mode 100644 pkgs/servers/http/apache-modules/mod_scep/openssl_setter_compat.h

diff --git a/pkgs/servers/http/apache-modules/mod_ca/default.nix b/pkgs/servers/http/apache-modules/mod_ca/default.nix
index 753af1be9452..64567a736d7b 100644
--- a/pkgs/servers/http/apache-modules/mod_ca/default.nix
+++ b/pkgs/servers/http/apache-modules/mod_ca/default.nix
@@ -1,19 +1,30 @@
-{ stdenv, fetchsvn, gnused, coreutils, pkgconfig, apacheHttpd, openssl, openldap }:
+{ stdenv, fetchurl, gnused, coreutils, pkgconfig, apacheHttpd, openssl, openldap }:
 
 stdenv.mkDerivation rec {
  name = "mod_ca";
 
  meta = with stdenv.lib; {
-    homepage = "https://redwax.eu";
-    description = "RedWax CA service modules.";
-    license = licenses.asl20;
-    # platforms = [ platforms.linux platforms.darwin ];
-    maintainers = with maintainers; [ dirkx ];
+   baseurl = "https://redwax.eu/dist/rs/";
+   suffix = ".tar.gz";
+
+   description = "RedWax CA service modules.";
+   homepage = "https://redwax.eu";
+
+   license = licenses.asl20;
+
+   maintainers = with maintainers; [ dirkx ];
+
+   version = "0.2.1";
+
+   # This propably should be a wildcard - as we build on all
+   # current NixOS platforms.
+   # platforms = [ platforms.linux platforms.darwin ]; 
+
  };
 
- src = fetchsvn {
-   url = "https://source.redwax.eu/svn/redwax/rs/mod_ca/trunk";
-   sha256 = "0llyx7wwdmw2pychg5396whzvfdvrk6q3kd25sw0fciwbw0hrr99";
+ src = fetchurl {
+   url = "${meta.baseurl}${name}-${meta.version}${meta.suffix}";
+   sha256 = "1pxapjrzdsk2s25vhgvf56fkakdqcbn9hjncwmqh0asl1pa25iic";
  };
 
  buildInputs = [ gnused coreutils pkgconfig apacheHttpd openssl openldap ];
diff --git a/pkgs/servers/http/apache-modules/mod_crl/default.nix b/pkgs/servers/http/apache-modules/mod_crl/default.nix
index a281cab70a0c..e87663b81086 100644
--- a/pkgs/servers/http/apache-modules/mod_crl/default.nix
+++ b/pkgs/servers/http/apache-modules/mod_crl/default.nix
@@ -1,18 +1,21 @@
-{ stdenv, fetchsvn, gnused, coreutils, pkgconfig, apacheHttpd, openssl, openldap, mod_ca, apr, aprutil }:
+{ stdenv, fetchurl, gnused, coreutils, pkgconfig, apacheHttpd, openssl, openldap, mod_ca, apr, aprutil }:
 
 stdenv.mkDerivation rec {
  name = "mod_crl";
 
  meta = with stdenv.lib; {
-    homepage = "https://redwax.eu";
     description = "RedWax CA service module to handle Certificate Revocation Lists.";
+    baseurl = "https://redwax.eu/dist/rs/";
+    suffix = ".tar.gz";
+    homepage = "https://redwax.eu";
     license = licenses.asl20;
     maintainers = with maintainers; [ dirkx ];
+    version = "0.2.1";
  };
 
- src = fetchsvn {
-   url = "https://source.redwax.eu/svn/redwax/rs/mod_crl/trunk";
-   sha256 = "0z9pvv8c10w9rrm29i1zn4vmvxnj525f9xpyy6pyrn26ijbs91qv";
+ src = fetchurl {
+   url = "${meta.baseurl}${name}-${meta.version}${meta.suffix}";
+   sha256 = "0k6iqn5a4bqdz3yx6d53f1r75c21jnwhxmmcq071zq0361xjzzj6";
  };
  buildInputs = [ mod_ca gnused coreutils pkgconfig apacheHttpd apr aprutil openssl openldap ];
 
diff --git a/pkgs/servers/http/apache-modules/mod_csr/default.nix b/pkgs/servers/http/apache-modules/mod_csr/default.nix
index 27d52d2e64b7..ab7d59d9ca52 100644
--- a/pkgs/servers/http/apache-modules/mod_csr/default.nix
+++ b/pkgs/servers/http/apache-modules/mod_csr/default.nix
@@ -1,20 +1,26 @@
-{ stdenv, fetchsvn, gnused, coreutils, pkgconfig, apacheHttpd, openssl, openldap, apr, aprutil, mod_ca }:
+{ stdenv, fetchurl, gnused, coreutils, pkgconfig, apacheHttpd, openssl, openldap, apr, aprutil, mod_ca }:
 
 stdenv.mkDerivation rec {
  name = "mod_csr";
 
  meta = with stdenv.lib; {
-    homepage = "https://redwax.eu";
     description = "RedWax CA service module to handle Certificate Signing Requests.";
+    baseurl = "https://redwax.eu/dist/rs/";
+    suffix = ".tar.gz";
+    homepage = "https://redwax.eu";
     license = licenses.asl20;
     maintainers = with maintainers; [ dirkx ];
+    version = "0.2.1";
  };
- src = fetchsvn {
-   url = "https://source.redwax.eu/svn/redwax/rs/mod_csr/trunk";
-   sha256 = "07fnswqxlv40kbj35vqhimk2qhwm01lky7y7z302hc1h14x2cn9z";
+
+ src = fetchurl {
+   url = "${meta.baseurl}${name}-${meta.version}${meta.suffix}";
+   sha256 = "01sdvv07kchdd6ssrmd2cbhj50qh2ibp5g5h6jy1jqbzp0b3j9ja";
  };
  buildInputs = [ mod_ca gnused coreutils pkgconfig apacheHttpd apr aprutil openssl openldap ];
 
+ preBuild = "cp ${./openssl_setter_compat.h} openssl_setter_compat.h";
+
  configurePlatforms = [];
  configureFlags = [
        "--with-apxs=${apacheHttpd.dev}/bin/apxs"
diff --git a/pkgs/servers/http/apache-modules/mod_csr/openssl_setter_compat.h b/pkgs/servers/http/apache-modules/mod_csr/openssl_setter_compat.h
new file mode 100644
index 000000000000..a2a9e0f7a18d
--- /dev/null
+++ b/pkgs/servers/http/apache-modules/mod_csr/openssl_setter_compat.h
@@ -0,0 +1,66 @@
+/* Licensed to Stichting The Commons Conservancy (TCC) under one or more
+ * contributor license agreements.  See the AUTHORS file distributed with
+ * this work for additional information regarding copyright ownership.
+ * TCC licenses this file to You under the Apache License, Version 2.0
+ * (the "License"); you may not use this file except in compliance with
+ * the License.  You may obtain a copy of the License at
+ *
+ *     http://www.apache.org/licenses/LICENSE-2.0
+ *
+ * Unless required by applicable law or agreed to in writing, software
+ * distributed under the License is distributed on an "AS IS" BASIS,
+ * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
+ * See the License for the specific language governing permissions and
+ * limitations under the License.
+ */
+
+// These routines are copies from OpenSSL/1.1.1 its x509/x509_req.c
+// and the private header files for that. They are needed as
+// starting with OpenSSL 1.1.0 the X509_req structure became
+// private; and got some get0 functions to access its internals.
+// But no getter's until post 1.1.1 (PR#10563). So this is a
+// stopgap for these lacking releases.
+//
+// Testest against: 
+//   openssl-1.0.2t 0x01000214fL (does not need it, privates still accessile)
+//   openssl-1.1.0l 0x0101000cfL (needs it)
+//   openssl-1.1.1d 0x01010104fL (last version that needs it)
+//   openssl-1.1.1-dev		 (should not need it - post PR#10563).
+//
+/* #if OPENSSL_VERSION_NUMBER >= 0x010100000L &&  OPENSSL_VERSION_NUMBER  <= 0x01010104fL */
+#if OPENSSL_VERSION_NUMBER >= 0x010100000L 
+#include "openssl/x509.h"
+
+#define HAS_OPENSSL_PR10563_WORK_AROUND
+
+struct X509_req_info_st {
+    ASN1_ENCODING enc;          
+    ASN1_INTEGER *version;     
+    X509_NAME *subject;       
+    X509_PUBKEY *pubkey;     
+    STACK_OF(X509_ATTRIBUTE) *attributes;
+};
+
+typedef _Atomic int CRYPTO_REF_COUNT;
+
+struct X509_req_st {
+    X509_REQ_INFO req_info; 
+    X509_ALGOR sig_alg;       
+    ASN1_BIT_STRING *signature; /* signature */
+    CRYPTO_REF_COUNT references;
+    CRYPTO_RWLOCK *lock;
+# ifndef OPENSSL_NO_SM2
+    ASN1_OCTET_STRING *sm2_id;
+# endif
+};
+
+
+static void _X509_REQ_set1_signature(X509_REQ *req, X509_ALGOR *palg)
+{
+    if (req->sig_alg.algorithm)
+        ASN1_OBJECT_free(req->sig_alg.algorithm);
+    if (req->sig_alg.parameter)
+        ASN1_TYPE_free(req->sig_alg.parameter);
+    req->sig_alg = *palg;
+}
+#endif
diff --git a/pkgs/servers/http/apache-modules/mod_ocsp/default.nix b/pkgs/servers/http/apache-modules/mod_ocsp/default.nix
index ba55efc2eaf8..369c31d4f6c7 100644
--- a/pkgs/servers/http/apache-modules/mod_ocsp/default.nix
+++ b/pkgs/servers/http/apache-modules/mod_ocsp/default.nix
@@ -1,19 +1,31 @@
-{ stdenv, fetchsvn, gnused, coreutils, pkgconfig, apacheHttpd, openssl, openldap, apr, aprutil, mod_ca }:
-with import <nixpkgs> {};
+{ stdenv, fetchurl, gnused, coreutils, pkgconfig, apacheHttpd, openssl, openldap, apr, aprutil, mod_ca }:
 
 stdenv.mkDerivation rec {
  name = "mod_ocsp";
 
  meta = with stdenv.lib; {
-    homepage = "https://redwax.eu";
-    description = "RedWax CA service modules of OCSP Online Certificate Validation";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ dirkx ];
+   description = "RedWax CA service modules of OCSP Online Certificate Validation";
+   suffix = ".tar.gz";
+
+   baseurl = "https://redwax.eu/dist/rs/";
+   homepage = "https://redwax.eu";
+
+   license = licenses.asl20;
+
+   maintainers = with maintainers; [ dirkx ];
+
+   version = "0.2.1";
+
+   # This propably should be a wildcard - as we build on all
+   # current NixOS platforms.
+   # platforms = [ platforms.linux platforms.darwin ]; 
+
  };
 
- src = fetchsvn {
-   url = "https://source.redwax.eu/svn/redwax/rs/mod_ocsp/trunk";
-   sha256 = "1qai3gcq3mdxqlycd3yns1p2kz0lbwl43573cr98hmrmgwzbwy9c";
+ src = fetchurl {
+   url = "${meta.baseurl}${name}-${meta.version}${meta.suffix}";
+
+   sha256 = "1vwgai56krdf8knb0mgy07ni9mqxk82bcb4gibwpnxvl6qwgv2i0";
  };
  buildInputs = [ mod_ca gnused coreutils pkgconfig apacheHttpd apr aprutil openssl openldap ];
 
diff --git a/pkgs/servers/http/apache-modules/mod_pkcs12/default.nix b/pkgs/servers/http/apache-modules/mod_pkcs12/default.nix
index 3319f1397218..f45d7f7ce295 100644
--- a/pkgs/servers/http/apache-modules/mod_pkcs12/default.nix
+++ b/pkgs/servers/http/apache-modules/mod_pkcs12/default.nix
@@ -1,18 +1,29 @@
-{ stdenv, fetchsvn, gnused, coreutils, pkgconfig, apacheHttpd, openssl, openldap, apr, aprutil, mod_ca }:
+{ stdenv, fetchurl, gnused, coreutils, pkgconfig, apacheHttpd, openssl, openldap, apr, aprutil, mod_ca }:
 
 stdenv.mkDerivation rec {
  name = "mod_pkcs12";
 
  meta = with stdenv.lib; {
-    homepage = "https://redwax.eu";
-    description = "RedWax CA service modules for PKCS#12 format files";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ dirkx ];
+   description = "RedWax CA service modules for PKCS#12 format files";
+   suffix = ".tar.gz";
+
+   baseurl = "https://redwax.eu/dist/rs/";
+   homepage = "https://redwax.eu";
+
+   license = licenses.asl20;
+
+   maintainers = with maintainers; [ dirkx ];
+
+   version = "0.2.1";
+
+   # This propably should be a wildcard - as we build on all
+   # current NixOS platforms.
+   # platforms = [ platforms.linux platforms.darwin ];
  };
 
- src = fetchsvn {
-   url = "https://source.redwax.eu/svn/redwax/rs/mod_pkcs12/trunk";
-   sha256 = "0ph88f3n0x7fdxdgv9vbmxxij7hy3gipf96vbp4546b9zr2fs6b8";
+ src = fetchurl {
+   url = "${meta.baseurl}${name}-${meta.version}${meta.suffix}";
+   sha256 = "0by4qfjs3a8q0amzwazfq8ii6ydv36v2mjga0jzc9i6xyl4rs6ai";
  };
 
  buildInputs = [ mod_ca gnused coreutils pkgconfig apacheHttpd apr aprutil openssl openldap ];
diff --git a/pkgs/servers/http/apache-modules/mod_scep/default.nix b/pkgs/servers/http/apache-modules/mod_scep/default.nix
index 292887d1d870..78341d4d61ee 100644
--- a/pkgs/servers/http/apache-modules/mod_scep/default.nix
+++ b/pkgs/servers/http/apache-modules/mod_scep/default.nix
@@ -1,21 +1,34 @@
-{ stdenv, fetchsvn, gnused, coreutils, pkgconfig, apacheHttpd, openssl, openldap , apr, aprutil, mod_ca}:
+{ stdenv, fetchurl, gnused, coreutils, pkgconfig, apacheHttpd, openssl, openldap , apr, aprutil, mod_ca}:
 
 stdenv.mkDerivation rec {
  name = "mod_scep";
 
  meta = with stdenv.lib; {
-    homepage = "https://redwax.eu";
-    description = "RedWax CA service modules for SCEP (Automatic ceritifcate issue/renewal)";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ dirkx ];
+   description = "RedWax CA service modules for SCEP (Automatic ceritifcate issue/renewal)";
+   suffix = ".tar.gz";
+
+   baseurl = "https://redwax.eu/dist/rs/";
+   homepage = "https://redwax.eu";
+
+   license = licenses.asl20;
+
+   maintainers = with maintainers; [ dirkx ];
+
+   version = "0.2.1";
+
+   # This propably should be a wildcard - as we build on all
+   # current NixOS platforms.
+   # platforms = [ platforms.linux platforms.darwin ]; 
+
  };
 
- src = fetchsvn {
-   url = "https://source.redwax.eu/svn/redwax/rs/mod_scep/trunk";
-   sha256 = "0b5np7mbfbczi8vmil9gy5rlh268idmz7p053rwy90v26y6wd8vv";
+ src = fetchurl {
+   url = "${meta.baseurl}${name}-${meta.version}${meta.suffix}";
+
+   sha256 = "14l8v6y6kx5dg8avb5ny95qdcgrw40ss80nqrgmw615mk7zcj81f";
  };
+ preBuild = "cp ${./openssl_setter_compat.h} openssl_setter_compat.h";
  buildInputs = [ mod_ca gnused coreutils pkgconfig apacheHttpd apr aprutil openssl openldap ];
-
  configurePlatforms = [];
  configureFlags = [
        "--with-apxs=${apacheHttpd.dev}/bin/apxs"
diff --git a/pkgs/servers/http/apache-modules/mod_scep/openssl_setter_compat.h b/pkgs/servers/http/apache-modules/mod_scep/openssl_setter_compat.h
new file mode 100644
index 000000000000..a2a9e0f7a18d
--- /dev/null
+++ b/pkgs/servers/http/apache-modules/mod_scep/openssl_setter_compat.h
@@ -0,0 +1,66 @@
+/* Licensed to Stichting The Commons Conservancy (TCC) under one or more
+ * contributor license agreements.  See the AUTHORS file distributed with
+ * this work for additional information regarding copyright ownership.
+ * TCC licenses this file to You under the Apache License, Version 2.0
+ * (the "License"); you may not use this file except in compliance with
+ * the License.  You may obtain a copy of the License at
+ *
+ *     http://www.apache.org/licenses/LICENSE-2.0
+ *
+ * Unless required by applicable law or agreed to in writing, software
+ * distributed under the License is distributed on an "AS IS" BASIS,
+ * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
+ * See the License for the specific language governing permissions and
+ * limitations under the License.
+ */
+
+// These routines are copies from OpenSSL/1.1.1 its x509/x509_req.c
+// and the private header files for that. They are needed as
+// starting with OpenSSL 1.1.0 the X509_req structure became
+// private; and got some get0 functions to access its internals.
+// But no getter's until post 1.1.1 (PR#10563). So this is a
+// stopgap for these lacking releases.
+//
+// Testest against: 
+//   openssl-1.0.2t 0x01000214fL (does not need it, privates still accessile)
+//   openssl-1.1.0l 0x0101000cfL (needs it)
+//   openssl-1.1.1d 0x01010104fL (last version that needs it)
+//   openssl-1.1.1-dev		 (should not need it - post PR#10563).
+//
+/* #if OPENSSL_VERSION_NUMBER >= 0x010100000L &&  OPENSSL_VERSION_NUMBER  <= 0x01010104fL */
+#if OPENSSL_VERSION_NUMBER >= 0x010100000L 
+#include "openssl/x509.h"
+
+#define HAS_OPENSSL_PR10563_WORK_AROUND
+
+struct X509_req_info_st {
+    ASN1_ENCODING enc;          
+    ASN1_INTEGER *version;     
+    X509_NAME *subject;       
+    X509_PUBKEY *pubkey;     
+    STACK_OF(X509_ATTRIBUTE) *attributes;
+};
+
+typedef _Atomic int CRYPTO_REF_COUNT;
+
+struct X509_req_st {
+    X509_REQ_INFO req_info; 
+    X509_ALGOR sig_alg;       
+    ASN1_BIT_STRING *signature; /* signature */
+    CRYPTO_REF_COUNT references;
+    CRYPTO_RWLOCK *lock;
+# ifndef OPENSSL_NO_SM2
+    ASN1_OCTET_STRING *sm2_id;
+# endif
+};
+
+
+static void _X509_REQ_set1_signature(X509_REQ *req, X509_ALGOR *palg)
+{
+    if (req->sig_alg.algorithm)
+        ASN1_OBJECT_free(req->sig_alg.algorithm);
+    if (req->sig_alg.parameter)
+        ASN1_TYPE_free(req->sig_alg.parameter);
+    req->sig_alg = *palg;
+}
+#endif
diff --git a/pkgs/servers/http/apache-modules/mod_spkac/default.nix b/pkgs/servers/http/apache-modules/mod_spkac/default.nix
index 74fc0fb43f00..4aebabd2b4cc 100644
--- a/pkgs/servers/http/apache-modules/mod_spkac/default.nix
+++ b/pkgs/servers/http/apache-modules/mod_spkac/default.nix
@@ -1,18 +1,31 @@
-{ stdenv, fetchsvn, gnused, coreutils, pkgconfig, apacheHttpd, openssl, openldap , apr, aprutil, mod_ca}:
+{ stdenv, fetchurl, gnused, coreutils, pkgconfig, apacheHttpd, openssl, openldap , apr, aprutil, mod_ca}:
 
 stdenv.mkDerivation rec {
  name = "mod_spkac";
 
  meta = with stdenv.lib; {
-    homepage = "https://redwax.eu";
-    description = "RedWax CA service module for handling the Netscape keygen requests. ";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ dirkx ];
+   description = "RedWax CA service module for handling the Netscape keygen requests. ";
+   suffix = ".tar.gz";
+
+   baseurl = "https://redwax.eu/dist/rs/";
+   homepage = "https://redwax.eu";
+
+   license = licenses.asl20;
+
+   maintainers = with maintainers; [ dirkx ];
+
+   version = "0.2.1";
+
+   # This propably should be a wildcard - as we build on all
+   # current NixOS platforms.
+   # platforms = [ platforms.linux platforms.darwin ]; 
+
  };
 
- src = fetchsvn {
-   url = "https://source.redwax.eu/svn/redwax/rs/mod_spkac/trunk";
-   sha256 = "0m9l30pa552jnrjrngk2k60sdqi7b8bsaiiz777bxxrxvaw5fyij";
+ src = fetchurl {
+   url = "${meta.baseurl}${name}-${meta.version}${meta.suffix}";
+
+   sha256 = "0x6ia9qcr7lx2awpv9cr4ndic5f4g8yqzmp2hz66zpzkmk2b2pyz";
  };
  buildInputs = [ mod_ca gnused coreutils pkgconfig apacheHttpd apr aprutil openssl openldap ];
 
diff --git a/pkgs/servers/http/apache-modules/mod_timestamp/default.nix b/pkgs/servers/http/apache-modules/mod_timestamp/default.nix
index aec2cb642461..8fb4f81dff56 100644
--- a/pkgs/servers/http/apache-modules/mod_timestamp/default.nix
+++ b/pkgs/servers/http/apache-modules/mod_timestamp/default.nix
@@ -1,18 +1,30 @@
-{ stdenv, fetchsvn, gnused, coreutils, pkgconfig, apacheHttpd, openssl, openldap, apr, aprutil, mod_ca}:
+{ stdenv, fetchurl, gnused, coreutils, pkgconfig, apacheHttpd, openssl, openldap, apr, aprutil, mod_ca}:
 
 stdenv.mkDerivation rec {
  name = "mod_timestamp";
 
  meta = with stdenv.lib; {
-    homepage = "https://redwax.eu";
-    description = "RedWax CA service module for issuing signed timestamps.";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ dirkx ];
+   description = "RedWax CA service module for issuing signed timestamps.";
+   suffix = ".tar.gz";
+
+   baseurl = "https://redwax.eu/dist/rs/";
+   homepage = "https://redwax.eu";
+
+   license = licenses.asl20;
+
+   maintainers = with maintainers; [ dirkx ];
+
+   version = "0.2.1";
+
+   # This propably should be a wildcard - as we build on all
+   # current NixOS platforms.
+   # platforms = [ platforms.linux platforms.darwin ]; 
  };
 
- src = fetchsvn {
-   url = "https://source.redwax.eu/svn/redwax/rs/mod_timestamp/trunk";
-   sha256 = "1gdd3vq4w8d6ppkwavpj6q1z21wmyzvjfb2sg2dkbkz1rs2bgfcx";
+ src = fetchurl {
+   url = "${meta.baseurl}${name}-${meta.version}${meta.suffix}";
+
+   sha256 = "0j4b04dbdwn9aff3da9m0lnqi0qbw6c6hhi81skl15kyc3vzp67f";
  };
  buildInputs = [ mod_ca gnused coreutils pkgconfig apacheHttpd apr aprutil openssl openldap ];
 
