From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] pythonPackages.nvidia-ml-py3: init at 7.352.0
Date: Sat, 07 Mar 2020 17:35:46 +0000
Message-ID: <81999.patch.fd5a82df5691@nixpkgs.nixlore.dev>
In-Reply-To: <81999@nixpkgs.nixlore.dev>
References: <81999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81999/commits/fd5a82df5691d42544d410f47756a028eb240877
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nvidia-ml-py3/default.nix   | 18 ++++++++++++++++++
 pkgs/top-level/python-packages.nix             |  2 ++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/development/python-modules/nvidia-ml-py3/default.nix

diff --git a/pkgs/development/python-modules/nvidia-ml-py3/default.nix b/pkgs/development/python-modules/nvidia-ml-py3/default.nix
new file mode 100644
index 000000000000..54c883b2f39b
--- /dev/null
+++ b/pkgs/development/python-modules/nvidia-ml-py3/default.nix
@@ -0,0 +1,18 @@
+{ stdenv, fetchPypi, buildPythonPackage }:
+
+buildPythonPackage rec {
+  pname = "nvidia-ml-py3";
+  version = "7.352.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0xqjypqj0cv7aszklyaad7x3fsqs0q0k3iwq7bk3zmz9ks8h43rr";
+  };
+
+  meta = with stdenv.lib; {
+    description = "Python Bindings for the NVIDIA Management Library";
+    homepage = "https://www.nvidia.com/en-us/";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ eadwu ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 29fbf3cd8a14..ac4b2c2a5573 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -935,6 +935,8 @@ in {
 
   nvchecker = callPackage ../development/python-modules/nvchecker { };
 
+  nvidia-ml-py3 = callPackage ../development/python-modules/nvidia-ml-py3 { };
+
   numericalunits = callPackage ../development/python-modules/numericalunits { };
 
   oath = callPackage ../development/python-modules/oath { };
