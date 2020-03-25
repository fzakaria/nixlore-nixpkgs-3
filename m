From: "Vladyslav Burzakovskyy" <vladislav.burzakovskij@satoshilabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.opensimplex: init at 2.0
Date: Wed, 25 Mar 2020 23:31:38 +0000
Message-ID: <83387.patch.12f0b935bd66@nixpkgs.nixlore.dev>
In-Reply-To: <83387@nixpkgs.nixlore.dev>
References: <83387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83387/commits/12f0b935bd66a689a044627e04e413d07a602ebc
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/opensimplex/default.nix    | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/opensimplex/default.nix

diff --git a/pkgs/development/python-modules/opensimplex/default.nix b/pkgs/development/python-modules/opensimplex/default.nix
new file mode 100644
index 000000000000..2a20b8c86f6b
--- /dev/null
+++ b/pkgs/development/python-modules/opensimplex/default.nix
@@ -0,0 +1,30 @@
+{ buildPythonPackage
+, lib
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "opensimplex";
+  version = "0.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0aqpksbwf52s3w2adz467df474prcqxazdq6nic63kdf1zhjpwak";
+  };
+
+  # Error "make: *** No rule to make target 'test'.  Stop."
+  doCheck = false;
+
+  checkPhase = ''
+    make test
+    make benchmark
+  '';
+
+  meta = with lib; {
+    description = "Python port of Kurt Spencer's OpenSimplex Noise functions for 2D, 3D and 4D.";
+    homepage = "https://github.com/lmas/opensimplex";
+    license = licenses.mit;
+    maintainers = with maintainers; [ mrmebelman ];
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 43a3af13aeff..aadba63423fd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2287,6 +2287,8 @@ in {
     pythonPackages = self;
   });
 
+  opensimplex = callPackage ../development/python-modules/opensimplex { };
+
   opentracing = callPackage ../development/python-modules/opentracing { };
 
   openidc-client = callPackage ../development/python-modules/openidc-client {};
