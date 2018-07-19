From: "Carlos D" <carlos.dagostino@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kube-shell: init at 0.0.21
Date: Thu, 19 Jul 2018 08:11:20 +0000
Message-ID: <43802.patch.423972a257a9@nixpkgs.nixlore.dev>
In-Reply-To: <43802@nixpkgs.nixlore.dev>
References: <43802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43802/commits/423972a257a9e5cc04456fb409200500b8c8bd51
X-GitHub-Login: carlosdagos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/kube-shell/default.nix | 46 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/tools/kube-shell/default.nix

diff --git a/pkgs/development/tools/kube-shell/default.nix b/pkgs/development/tools/kube-shell/default.nix
new file mode 100644
index 000000000000..069d5860bc71
--- /dev/null
+++ b/pkgs/development/tools/kube-shell/default.nix
@@ -0,0 +1,46 @@
+{ lib, pythonPackages, fetchFromGitHub }:
+
+let
+  inherit (pythonPackages) python;
+in
+pythonPackages.buildPythonApplication rec {
+  name = "kube-shell-${version}";
+  version = "0.0.21";
+
+  src = fetchFromGitHub {
+    sha256 = "0966szv0n6mpsxfphv8z4h1h1rikhx4k8z3v5p9b2vmmw8048rn5";
+    rev = "v${version}";
+    repo = "kube-shell";
+    owner = "cloudnativelabs";
+  };
+
+  buildInputs = with pythonPackages; [ pexpect ];
+
+  buildPhase = ''
+    export HOME=$(mktemp -d)
+    ${python.interpreter} setup.py build
+  '';
+
+  installPhase = ''
+    mkdir -p "$out/lib/${python.libPrefix}/site-packages"
+    export PYTHONPATH="$out/lib/${python.libPrefix}/site-packages:$PYTHONPATH"
+    ${python.interpreter} setup.py install \
+      --install-lib=$out/lib/${python.libPrefix}/site-packages \
+      --prefix="$out"
+  '';
+
+  checkPhase = ''
+    PATH="$out/bin:$PATH" ${python.interpreter} kubeshell/tests/test_cli.py
+  '';
+
+  meta = with lib; {
+    description = "An integrated shell for working with Kubernetes";
+    longDescription = ''
+      Rich command-line interface for kubectl with auto-completion and
+      syntax highlighting.
+    '';
+    homepage = "https://github.com/cloudnativelabs/kube-shell";
+    license = licenses.asl20;
+    maintainers = [ maintainers.carlosdagos ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5a5def85f406..c9aeee1d6001 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8261,6 +8261,8 @@ with pkgs;
 
   kube-aws = callPackage ../development/tools/kube-aws { };
 
+  kube-shell = callPackage ../development/tools/kube-shell { };
+
   Literate = callPackage ../development/tools/literate-programming/Literate {};
 
   lcov = callPackage ../development/tools/analysis/lcov { };
