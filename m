From: "Guillaume Desforges" <aceus02@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ramp-workflow: init at v0.2.0+53.gf48b024
Date: Sun, 01 Dec 2019 12:31:42 +0000
Message-ID: <74782.patch.a287602c0fa9@nixpkgs.nixlore.dev>
In-Reply-To: <74782@nixpkgs.nixlore.dev>
References: <74782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74782/commits/a287602c0fa9e0b0e72145253a5fe6ef90fa2707
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ramp-workflow/default.nix  | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/ramp-workflow/default.nix

diff --git a/pkgs/development/python-modules/ramp-workflow/default.nix b/pkgs/development/python-modules/ramp-workflow/default.nix
new file mode 100644
index 000000000000..0f50c02534d9
--- /dev/null
+++ b/pkgs/development/python-modules/ramp-workflow/default.nix
@@ -0,0 +1,54 @@
+{ stdenv
+, buildPythonPackage
+, fetchFromGitHub
+, numpy
+, scipy
+, pandas
+, scikitlearn
+, cloudpickle
+, click
+, pytest
+, pytestcov
+, codecov
+, flake8
+, nbconvert
+, jupyter_client
+, seaborn
+, netcdf4
+, xarray
+, scikitimage
+, joblib
+, Keras
+, tensorflow
+}:
+
+buildPythonPackage rec {
+  pname = "ramp-workflow";
+  version = "v0.2.0+53.gf48b024";
+
+  # checks not working atm
+  # see https://github.com/paris-saclay-cds/ramp-workflow/issues/192
+  doCheck = false;
+  checkInputs = [
+    pytest pytestcov codecov flake8 nbconvert jupyter_client seaborn netcdf4 xarray scikitimage joblib Keras tensorflow
+  ];
+
+  propagatedBuildInputs = [
+    numpy scipy pandas scikitlearn cloudpickle click
+  ];
+
+  src = fetchFromGitHub {
+    owner = "paris-saclay-cds";
+    repo = pname;
+    rev = "f48b024642c0756d9e12717067cbca224e34b9ce";
+    sha256 = "1xlw3jyfn3nkfbryj8dcm04h5l82w2bhds8cynik7v6mds4jxgll";
+  };
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/paris-saclay-cds/ramp-workflow;
+    description = "Build, manage, and optimize data analytics workflows";
+    license = licenses.bsd3;
+    maintainers = [ maintainers.GuillaumeDesforges ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ef1928cb87c4..b6760beebd1c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5021,6 +5021,8 @@ in {
 
   Pyro4 = callPackage ../development/python-modules/pyro4 { };
 
+  ramp-workflow = callPackage ../development/python-modules/ramp-workflow {};
+
   root_numpy = callPackage ../development/python-modules/root_numpy { };
 
   rootpy = callPackage ../development/python-modules/rootpy { };
