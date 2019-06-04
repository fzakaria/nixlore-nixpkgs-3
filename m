From: "Klaas van Schelven" <klaas@vanschelven.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python: azure-keyvault: init at 1.1.0
Date: Tue, 04 Jun 2019 14:56:06 +0000
Message-ID: <62666.patch.cea0341d05c3@nixpkgs.nixlore.dev>
In-Reply-To: <62666@nixpkgs.nixlore.dev>
References: <62666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62666/commits/cea0341d05c37337cf8250200cd8c617c5622a2e
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-keyvault/default.nix | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/azure-keyvault/default.nix

diff --git a/pkgs/development/python-modules/azure-keyvault/default.nix b/pkgs/development/python-modules/azure-keyvault/default.nix
new file mode 100644
index 000000000000..6607b5ea4052
--- /dev/null
+++ b/pkgs/development/python-modules/azure-keyvault/default.nix
@@ -0,0 +1,34 @@
+{ pkgs
+, buildPythonPackage
+, fetchPypi
+, azure-common
+, isPyPy
+, python
+, msrestazure
+}:
+
+# lowPrio to avoid a collision with azure-common's azure/__init__.py file
+pkgs.lib.lowPrio (buildPythonPackage rec {
+  version = "1.1.0";
+  pname = "azure-keyvault";
+  disabled = isPyPy;
+
+  src = fetchPypi {
+    inherit pname version;
+    extension = "zip";
+    sha256 = "0jfxm8lx8dzs3v2b04ljizk8gfckbm5l2v86rm7k0npbfvryba1p";
+  };
+
+  propagatedBuildInputs = [ azure-common msrestazure ];
+
+  postInstall = ''
+    echo "__import__('pkg_resources').declare_namespace(__name__)" >> "$out/lib/${python.libPrefix}"/site-packages/azure/__init__.py
+  '';
+
+  meta = with pkgs.lib; {
+    description = "This is the Microsoft Azure Key Vault Client Library.";
+    homepage = "https://azure.microsoft.com/en-us/develop/python/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ vanschelven ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 575237b1ebf2..f7e6c46dd362 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -249,6 +249,8 @@ in {
 
   azure-common = callPackage ../development/python-modules/azure-common { };
 
+  azure-keyvault = callPackage ../development/python-modules/azure-keyvault { };
+
   azure-mgmt-common = callPackage ../development/python-modules/azure-mgmt-common { };
 
   azure-mgmt-compute = callPackage ../development/python-modules/azure-mgmt-compute { };
