From: "Farkas, Arnold" <arnold.farkas@worldquant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.mimesis: init at 3.3.0
Date: Wed, 05 Feb 2020 14:57:21 +0000
Message-ID: <79278.patch.92072d75c14f@nixpkgs.nixlore.dev>
In-Reply-To: <79278@nixpkgs.nixlore.dev>
References: <79278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79278/commits/92072d75c14fef96908cfa36742718dcb620b5f4
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mimesis/default.nix        | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/mimesis/default.nix

diff --git a/pkgs/development/python-modules/mimesis/default.nix b/pkgs/development/python-modules/mimesis/default.nix
new file mode 100644
index 000000000000..54a74b6cce79
--- /dev/null
+++ b/pkgs/development/python-modules/mimesis/default.nix
@@ -0,0 +1,31 @@
+{ lib, buildPythonPackage, fetchFromGitHub, isPy27, pytest, pytest-flake8, pytest-isort, pytest-mock, pytz }:
+
+buildPythonPackage rec {
+  pname = "mimesis";
+  version = "3.3.0";
+  disabled = isPy27;
+  
+  src = fetchFromGitHub {
+    owner = "lk-geimfari";
+    repo = "mimesis";
+    rev = "v" + version;
+    sha256 = "0rqbpqznp5d54nfdyazywb9vw6v38vzcbkfwl0h2d2l48fc0mifh";
+  };
+  
+  propagatedBuildInputs = [ pytz ];
+  
+  checkInputs = [ pytest pytest-flake8 pytest-isort pytest-mock ];
+  
+  checkPhase = ''
+    # deselect test_download_image and test_stock_image: the tests require access to external network
+    # deselect test_cpf_with_666_prefix: mocker cannot be used as context manager
+    pytest tests -k 'not test_download_image and not test_stock_image and not test_cpf_with_666_prefix' 
+  '';
+  
+  meta = with lib; {
+    description = "Fake data generator";
+    homepage = "https://github.com/lk-geimfari/mimesis";
+    license = licenses.mit;
+    maintainers = [ maintainers.arnoldfarkas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 148990650dd2..0e6e2bd00838 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -845,6 +845,8 @@ in {
 
   maxminddb = callPackage ../development/python-modules/maxminddb { };
 
+  mimesis = callPackage ../development/python-modules/mimesis { };
+  
   mininet-python = (toPythonModule (pkgs.mininet.override{ inherit python; })).py;
 
   mkl-service = callPackage ../development/python-modules/mkl-service { };
