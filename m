From: "Julien Dehos" <dehos@univ-littoral.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.nevergrad: init at 0.3.2
Date: Tue, 18 Feb 2020 10:35:04 +0000
Message-ID: <80424.patch.0455d160a3f5@nixpkgs.nixlore.dev>
In-Reply-To: <80424@nixpkgs.nixlore.dev>
References: <80424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80424/commits/0455d160a3f5b462735d55749ad38edcb57426e1
X-GitHub-Login: juliendehos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nevergrad/default.nix      | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/nevergrad/default.nix

diff --git a/pkgs/development/python-modules/nevergrad/default.nix b/pkgs/development/python-modules/nevergrad/default.nix
new file mode 100644
index 000000000000..30c38d53b8b0
--- /dev/null
+++ b/pkgs/development/python-modules/nevergrad/default.nix
@@ -0,0 +1,45 @@
+{ lib, buildPythonPackage, fetchFromGitHub, isPy3k, python
+, bayesian-optimization
+, cma
+, gym 
+, matplotlib
+, opencv4
+, pandas
+, pytest
+, pytorch
+, typing-extensions
+}:
+
+buildPythonPackage rec {
+  pname = "nevergrad";
+  version = "0.3.2";
+  disabled = !isPy3k;
+
+  src = fetchFromGitHub {
+    owner = "facebookresearch";
+    repo = "nevergrad";
+    rev = "v${version}";
+    sha256 = "1rbvlm2bivgi1jslnc52mqhpw2bkznh8crk69yfwkkxifcyl1gl9";
+  };
+
+  propagatedBuildInputs = [
+    bayesian-optimization
+    cma
+    gym 
+    matplotlib
+    opencv4
+    pandas
+    pytorch
+    typing-extensions
+  ];
+
+  checkInputs = [ pytest ];
+  checkPhase = "pytest";
+
+  meta = with lib; {
+    description = "A gradient-free optimization platform";
+    homepage = "https://github.com/facebookresearch/nevergrad";
+    license = licenses.mit;
+    maintainers = with maintainers; [ juliendehos ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 63cde6669fe8..61c225c409e0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -905,6 +905,8 @@ in {
     inherit python;
   };
 
+  nevergrad = callPackage ../development/python-modules/nevergrad { };
+
   nix-prefetch-github = callPackage ../development/python-modules/nix-prefetch-github { };
 
   nixpart = callPackage ../tools/filesystems/nixpart { };
