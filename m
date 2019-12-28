From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/24] pythonPackages.fluidasserts: init at 2019.12.711
Date: Sat, 28 Dec 2019 09:25:29 +0000
Message-ID: <76597.patch.c392f980643a@nixpkgs.nixlore.dev>
In-Reply-To: <76597@nixpkgs.nixlore.dev>
References: <76597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76597/commits/c392f980643a5238e4097405d6445e6edd29de10
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fluidasserts/default.nix   | 90 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 40 ++++++++-
 2 files changed, 128 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/fluidasserts/default.nix

diff --git a/pkgs/development/python-modules/fluidasserts/default.nix b/pkgs/development/python-modules/fluidasserts/default.nix
new file mode 100644
index 000000000000..e4e8457e4846
--- /dev/null
+++ b/pkgs/development/python-modules/fluidasserts/default.nix
@@ -0,0 +1,90 @@
+{ buildPythonPackage
+, fetchPypi
+, lib
+
+# Python Dependencies
+, pythonPackages
+}:
+
+buildPythonPackage rec {
+  pname = "fluidasserts";
+  version = "19.12.38711";
+
+  src = fetchPypi {
+    inherit pname version;
+    format = "setuptools";
+    extension = "zip";
+    sha256 = "0ll29kxavb47l39kcr7p4qcdxrf8m0n1z12zn7bnq1f798kl03nb";
+  };
+
+  patchPhase = ''
+    # Version mismatches between current FluidAsserts and Nix
+    substituteInPlace ./setup.py \
+      --replace 'colorama==0.4.1' 'colorama==0.4.3' \
+      --replace 'gitpython==3.0.4' 'gitpython==3.0.5' \
+      --replace 'pycrypto==2.6.1' 'pycrypto==3.9.4' \
+      --replace 'pysmb==1.1.27' 'pysmb==1.1.28' \
+      --replace 'tlslite-ng==0.8.0-alpha29' 'tlslite-ng==0.7.5' \
+
+    # Functionality that will be not present for the momment
+    substituteInPlace ./setup.py \
+      --replace "'azure==4.0.0'," "" \
+      --replace "'pytesseract==0.3.0'," "" \
+  '';
+
+  propagatedBuildInputs = with pythonPackages; [
+    aiohttp
+    androguard
+    azure-identity
+    azure-keyvault-keys
+    azure-keyvault-secrets
+    bandit
+    bcrypt
+    beautifulsoup4
+    boto3
+    cfn-flip
+    cython
+    dnspython
+    colorama
+    configobj
+    defusedxml
+    GitPython
+    google_api_python_client
+    kubernetes
+    ldap3
+    mixpanel
+    mysql-connector
+    names
+    ntplib
+    oyaml
+    paramiko
+    pillow
+    psycopg2
+    pycrypto
+    pygments
+    pyjks
+    pymssql
+    pynacl
+    pyopenssl
+    pypdf2
+    pysmb
+    python_magic
+    pytz
+    pywinrm
+    requirements-detector
+    selenium
+    tlslite-ng
+    viewstate
+  ];
+
+  doCheck = false;
+
+  meta = {
+    description = "Fluid Asserts is an engine to automate the closing of security findings over execution environments.";
+    homepage = "https://gitlab.com/fluidattacks/asserts";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [
+      kamadorueda
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 273695af1363..69599a1795de 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -268,6 +268,8 @@ in {
 
   azure-batch = callPackage ../development/python-modules/azure-batch { };
 
+  azure-core = callPackage ../development/python-modules/azure-core { };
+
   azure-cosmosdb-nspkg = callPackage ../development/python-modules/azure-cosmosdb-nspkg { };
 
   azure-cosmosdb-table = callPackage ../development/python-modules/azure-cosmosdb-table { };
@@ -280,8 +282,14 @@ in {
 
   azure-graphrbac = callPackage ../development/python-modules/azure-graphrbac { };
 
+  azure-identity = callPackage ../development/python-modules/azure-identity { };
+
   azure-keyvault = callPackage ../development/python-modules/azure-keyvault { };
 
+  azure-keyvault-keys = callPackage ../development/python-modules/azure-keyvault-keys { };
+
+  azure-keyvault-secrets = callPackage ../development/python-modules/azure-keyvault-secrets { };
+
   azure-loganalytics = callPackage ../development/python-modules/azure-loganalytics { };
 
   azure-servicebus = callPackage ../development/python-modules/azure-servicebus { };
@@ -654,6 +662,10 @@ in {
 
   flufl_lock = callPackage ../development/python-modules/flufl/lock.nix { };
 
+  fluidasserts = callPackage ../development/python-modules/fluidasserts {
+    pythonPackages = self;
+  };
+
   foxdot = callPackage ../development/python-modules/foxdot { };
 
   fsspec = callPackage ../development/python-modules/fsspec { };
@@ -883,6 +895,8 @@ in {
       pythonPackages = self;
     });
 
+  oyaml = callPackage ../development/python-modules/oyaml { };
+
   palettable = callPackage ../development/python-modules/palettable { };
 
   papermill = callPackage ../development/python-modules/papermill { };
@@ -1261,6 +1275,8 @@ in {
 
   remotecv = callPackage ../development/python-modules/remotecv { };
 
+  requirements-detector = callPackage ../development/python-modules/requirements-detector { };
+
   pyzufall = callPackage ../development/python-modules/pyzufall { };
 
   rig = callPackage ../development/python-modules/rig { };
@@ -1639,6 +1655,8 @@ in {
 
   babelfish = callPackage ../development/python-modules/babelfish {};
 
+  bandit = callPackage ../development/python-modules/bandit { };
+
   basiciw = callPackage ../development/python-modules/basiciw {
     inherit (pkgs) gcc wirelesstools;
   };
@@ -2776,6 +2794,8 @@ in {
 
   myfitnesspal = callPackage ../development/python-modules/myfitnesspal { };
 
+  names = callPackage ../development/python-modules/names { };
+
   natsort = callPackage ../development/python-modules/natsort { };
 
   naturalsort = callPackage ../development/python-modules/naturalsort { };
@@ -3490,7 +3510,7 @@ in {
   google_api_core = callPackage ../development/python-modules/google_api_core { };
 
   google_api_python_client = let
-    google_api_python_client = callPackage ../development/python-modules/google-api-python-client { };
+    google_api_python_client = callPackage ../development/python-modules/google_api_python_client { };
   in if isPy3k then google_api_python_client else
     # Python 2.7 support was deprecated but is still needed by weboob and duplicity
     google_api_python_client.overridePythonAttrs (old: rec {
@@ -3901,7 +3921,7 @@ in {
 
   py_scrypt = callPackage ../development/python-modules/py_scrypt { };
 
-  python_magic = callPackage ../development/python-modules/python-magic { };
+  python_magic = callPackage ../development/python-modules/python_magic { };
 
   magic = callPackage ../development/python-modules/magic { };
 
@@ -4020,6 +4040,10 @@ in {
 
   mplleaflet = callPackage ../development/python-modules/mplleaflet { };
 
+  msal = callPackage ../development/python-modules/msal { };
+
+  msal-extensions = callPackage ../development/python-modules/msal-extensions { };
+
   multidict = callPackage ../development/python-modules/multidict { };
 
   munch = callPackage ../development/python-modules/munch { };
@@ -4143,6 +4167,8 @@ in {
 
   mysql-connector = callPackage ../development/python-modules/mysql-connector { };
 
+  mysql-connector-python = callPackage ../development/python-modules/mysql-connector-python { };
+
   namebench = callPackage ../development/python-modules/namebench { };
 
   namedlist = callPackage ../development/python-modules/namedlist { };
@@ -4502,6 +4528,8 @@ in {
 
   pybase64 = callPackage ../development/python-modules/pybase64 { };
 
+  pyjks = callPackage ../development/python-modules/pyjks { };
+
   pylibconfig2 = callPackage ../development/python-modules/pylibconfig2 { };
 
   pylibmc = callPackage ../development/python-modules/pylibmc {};
@@ -4707,6 +4735,8 @@ in {
 
   pyshp = callPackage ../development/python-modules/pyshp { };
 
+  pysmb = callPackage ../development/python-modules/pysmb { };
+
   pysmbc = callPackage ../development/python-modules/pysmbc {
     inherit (pkgs) pkgconfig;
   };
@@ -5350,6 +5380,8 @@ in {
 
   twisted = callPackage ../development/python-modules/twisted { };
 
+  twofish = callPackage ../development/python-modules/twofish { };
+
   txtorcon = callPackage ../development/python-modules/txtorcon { };
 
   tzlocal = callPackage ../development/python-modules/tzlocal { };
@@ -5787,6 +5819,8 @@ in {
 
   pyuv = callPackage ../development/python-modules/pyuv { };
 
+  viewstate = callPackage ../development/python-modules/viewstate { };
+
   virtualenv-clone = callPackage ../development/python-modules/virtualenv-clone { };
 
   virtualenvwrapper = callPackage ../development/python-modules/virtualenvwrapper { };
@@ -6324,6 +6358,8 @@ in {
 
   jaraco_stream = callPackage ../development/python-modules/jaraco_stream { };
 
+  javaobj-py3 = callPackage ../development/python-modules/javaobj-py3 { };
+
   javaproperties = callPackage ../development/python-modules/javaproperties { };
 
   tempora= callPackage ../development/python-modules/tempora { };
