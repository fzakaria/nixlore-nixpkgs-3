From: "tbenst" <lensman@tylerbenster.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.test-tube: init at 0.7.5
Date: Tue, 07 Jan 2020 00:29:47 +0000
Message-ID: <77155.patch.75287d144687@nixpkgs.nixlore.dev>
In-Reply-To: <77155@nixpkgs.nixlore.dev>
References: <77155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77155/commits/75287d14468790c228c2e1e918d2965ae2762630
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/test-tube/default.nix      | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/test-tube/default.nix

diff --git a/pkgs/development/python-modules/test-tube/default.nix b/pkgs/development/python-modules/test-tube/default.nix
new file mode 100644
index 000000000000..f243044ce7b3
--- /dev/null
+++ b/pkgs/development/python-modules/test-tube/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, isPy3k
+, pandas
+, imageio
+, tensorflow-tensorboard
+, pytorch
+, future
+, tensorflow
+}:
+
+buildPythonPackage rec {
+  pname = "test-tube";
+  version = "0.7.5";
+
+  disabled = !isPy3k; # requires python version >=3.6
+
+  src = fetchFromGitHub {
+    owner = "williamFalcon";
+    repo = pname;
+    rev = version;
+    sha256 = "0zpvlp1ybp2dhgap8jsalpfdyg8ycjhlfi3xrdf5dqffqvh2yhp2";
+  };
+
+  doCheck = false;
+  checkInputs = [
+      tensorflow
+  ];
+
+  propagatedBuildInputs = [
+    pandas
+    imageio
+    tensorflow-tensorboard
+    pytorch
+    future
+  ];
+
+  meta = with lib; {
+    description = "PyTorch Lightning is the lightweight PyTorch wrapper for ML researchers. Scale your models. Write less boilerplate";
+    homepage = https://github.com/williamFalcon/pytorch-lightning;
+    license = licenses.asl20;
+    # maintainers = [ maintainers. ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9dfa595f231b..d7ca91d11412 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5623,6 +5623,8 @@ in {
 
   testtools = callPackage ../development/python-modules/testtools { };
 
+  test-tube = callPackage ../development/python-modules/test-tube { };
+
   traitlets = callPackage ../development/python-modules/traitlets { };
 
   transitions = callPackage ../development/python-modules/transitions { };
