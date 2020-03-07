From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] pythonPackages.azure-cognitiveservices-search-imagesearch: init at 2.0.0
Date: Sat, 07 Mar 2020 17:35:47 +0000
Message-ID: <81999.patch.b8fdba9effe2@nixpkgs.nixlore.dev>
In-Reply-To: <81999@nixpkgs.nixlore.dev>
References: <81999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81999/commits/b8fdba9effe256bdea154b607109d432c2a46b9a
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/azure-cognitiveservices-search-imagesearch/default.nix

diff --git a/pkgs/development/python-modules/azure-cognitiveservices-search-imagesearch/default.nix b/pkgs/development/python-modules/azure-cognitiveservices-search-imagesearch/default.nix
new file mode 100644
index 000000000000..ab2c31f9fb5a
--- /dev/null
+++ b/pkgs/development/python-modules/azure-cognitiveservices-search-imagesearch/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchPypi, buildPythonPackage
+, azure-common, msrestazure }:
+
+buildPythonPackage rec {
+  pname = "azure-cognitiveservices-search-imagesearch";
+  version = "2.0.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0s8h1ip6ylm030i498bq0wpr3l68my7hbij7jgvj490379v909da";
+
+    extension = "zip";
+  };
+
+  propagatedBuildInputs = [
+    azure-common msrestazure
+  ];
+
+  dontUseSetuptoolsCheck = true;
+
+  meta = with stdenv.lib; {
+    description = "Azure SDK for Python";
+    homepage = "https://docs.microsoft.com/en-us/azure/python/?view=azure-python";
+    license = licenses.mit;
+    maintainers = with maintainers; [ eadwu ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ac4b2c2a5573..446f5a1055fb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -272,6 +272,8 @@ in {
 
   azure-batch = callPackage ../development/python-modules/azure-batch { };
 
+  azure-cognitiveservices-search-imagesearch = callPackage ../development/python-modules/azure-cognitiveservices-search-imagesearch { };
+
   azure-core = callPackage ../development/python-modules/azure-core { };
 
   azure-cosmosdb-nspkg = callPackage ../development/python-modules/azure-cosmosdb-nspkg { };
