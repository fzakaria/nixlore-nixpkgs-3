From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.azure-devops: init at 5.0.0b8
Date: Sun, 16 Jun 2019 07:00:43 +0000
Message-ID: <63187.patch.4a258000332a@nixpkgs.nixlore.dev>
In-Reply-To: <63187@nixpkgs.nixlore.dev>
References: <63187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63187/commits/4a258000332a1f02f207f6360dd20a29952ab95a
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-devops/default.nix   | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/azure-devops/default.nix

diff --git a/pkgs/development/python-modules/azure-devops/default.nix b/pkgs/development/python-modules/azure-devops/default.nix
new file mode 100644
index 000000000000..c3b70daa7953
--- /dev/null
+++ b/pkgs/development/python-modules/azure-devops/default.nix
@@ -0,0 +1,29 @@
+{ buildPythonPackage
+, lib
+, fetchPypi
+, msrest
+}:
+
+buildPythonPackage rec {
+  version = "5.0.0b8";
+  pname = "azure-devops";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1hssbmg53zkixnr5hj52arwyq2k06jygxm49py88nnlbkkhxhxaf";
+  };
+
+  propagatedBuildInputs = [ msrest ];
+
+  # Tests are highly impure
+  checkPhase = ''
+    python -c 'import azure.devops.version; print(azure.devops.version.VERSION)'
+  '';
+
+  meta = with lib; {
+    description = "Python APIs for interacting with and managing Azure DevOps";
+    homepage = https://github.com/microsoft/azure-devops-python-api;
+    license = licenses.mit;
+    maintainers = with maintainers; [ jonringer ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 61801eee1581..b561c3779bd3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -254,6 +254,8 @@ in {
 
   azure-common = callPackage ../development/python-modules/azure-common { };
 
+  azure-devops = callPackage ../development/python-modules/azure-devops { };
+
   azure-mgmt-common = callPackage ../development/python-modules/azure-mgmt-common { };
 
   azure-mgmt-compute = callPackage ../development/python-modules/azure-mgmt-compute { };
