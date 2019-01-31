From: "Peter Romfeld" <peter.romfeld.hk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.azure-keyvault: init at 1.1.0 pythonPackages.msrestazure: init at 0.6.0 pythonPackages.msrest: init at 0.6.4
Date: Thu, 31 Jan 2019 04:34:37 +0000
Message-ID: <54976.patch.376b7fd8141a@nixpkgs.nixlore.dev>
In-Reply-To: <54976@nixpkgs.nixlore.dev>
References: <54976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54976/commits/376b7fd8141a02629843077d3afb8d1f20c79401
X-GitHub-Login: peterromfeldhk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-keyvault/default.nix | 25 +++++++++++++++++
 .../python-modules/msrest/default.nix         | 27 +++++++++++++++++++
 .../python-modules/msrestazure/default.nix    | 26 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  6 +++++
 4 files changed, 84 insertions(+)
 create mode 100644 pkgs/development/python-modules/azure-keyvault/default.nix
 create mode 100644 pkgs/development/python-modules/msrest/default.nix
 create mode 100644 pkgs/development/python-modules/msrestazure/default.nix

diff --git a/pkgs/development/python-modules/azure-keyvault/default.nix b/pkgs/development/python-modules/azure-keyvault/default.nix
new file mode 100644
index 000000000000..5ac83c5db656
--- /dev/null
+++ b/pkgs/development/python-modules/azure-keyvault/default.nix
@@ -0,0 +1,25 @@
+{ lib, buildPythonPackage, fetchFromGitHub
+, azure-common, msrest, msrestazure }:
+
+buildPythonPackage rec {
+  pname = "azure-keyvault";
+  version = "1.1.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    extension = "zip";
+    sha256 = "0jfxm8lx8dzs3v2b04ljizk8gfckbm5l2v86rm7k0npbfvryba1p";
+  };
+
+  propagatedBuildInputs = [ azure-common msrest msrestazure ];
+
+  # no tests in pypi package, not sure how to do fetchFromGitHub with this monorepo
+  # doCheck = false;
+
+  meta = with lib; {
+    description = "Microsoft Azure Key Vault Client Library";
+    homepage = https://github.com/Azure/azure-sdk-for-python/tree/master/azure-keyvault;
+    maintainers= with maintainers; [ peterromfeldhk ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/development/python-modules/msrest/default.nix b/pkgs/development/python-modules/msrest/default.nix
new file mode 100644
index 000000000000..0abf1508113a
--- /dev/null
+++ b/pkgs/development/python-modules/msrest/default.nix
@@ -0,0 +1,27 @@
+{ lib, buildPythonPackage, fetchFromGitHub
+, isodate, requests, requests_oauthlib }:
+
+buildPythonPackage rec {
+  pname = "msrest";
+  version = "0.6.4";
+
+  src = fetchFromGitHub {
+    owner = "Azure";
+    repo = "${pname}-for-python";
+    rev = "v${version}";
+    sha256 = "0ilrc06qq0dw4qqzq1dq2vs6nymc39h19w52dwcyawwfalalnjzi";
+  };
+
+  propagatedBuildInputs = [ isodate requests requests_oauthlib ];
+
+  # TypeError: async_poller() missing 4 required positional arguments: 'client',
+  # 'initial_response', 'deserialization_callback', and 'polling_method'
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Microsoft wrapper around requests";
+    homepage = https://github.com/Azure/msrest-for-python;
+    maintainers = with maintainers; [ peterromfeldhk ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/development/python-modules/msrestazure/default.nix b/pkgs/development/python-modules/msrestazure/default.nix
new file mode 100644
index 000000000000..afab73ca40d0
--- /dev/null
+++ b/pkgs/development/python-modules/msrestazure/default.nix
@@ -0,0 +1,26 @@
+{ lib, buildPythonPackage, fetchPypi
+, adal, msrest }:
+
+buildPythonPackage rec {
+  pname = "msrestazure";
+  version = "0.6.0";
+
+  # for some reason if i use fetchFromGitHub azure-keyvault can not find it anymore
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "06s04f6nng4na2663kc12a3skiaqb631nscjfwpsrx4lzkf8bccr";
+  };
+
+  propagatedBuildInputs = [ adal msrest ];
+
+  # TypeError: async_poller() missing 4 required positional arguments: 'client',
+  # 'initial_response', 'deserialization_callback', and 'polling_method'
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Microsoft Azure REST operations";
+    homepage = https://github.com/Azure/msrestazure-for-python;
+    maintainers = with maintainers; [ peterromfeldhk ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4db7eb9fbf71..74ababaf7ca9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -226,6 +226,8 @@ in {
 
   azure-common = callPackage ../development/python-modules/azure-common { };
 
+  azure-keyvault = callPackage ../development/python-modules/azure-keyvault { };
+
   azure-mgmt-common = callPackage ../development/python-modules/azure-mgmt-common { };
 
   azure-mgmt-compute = callPackage ../development/python-modules/azure-mgmt-compute { };
@@ -3108,6 +3110,10 @@ in {
     '';
   };
 
+  msrest = callPackage ../development/python-modules/msrest {};
+
+  msrestazure = callPackage ../development/python-modules/msrestazure {};
+
   msrplib = callPackage ../development/python-modules/msrplib { };
 
   multipledispatch = callPackage ../development/python-modules/multipledispatch { };
