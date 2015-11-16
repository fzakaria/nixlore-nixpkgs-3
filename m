From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.datadog: init at 0.10.0
Date: Mon, 16 Nov 2015 14:36:02 +0000
Message-ID: <11062.patch.ac97469edda8@nixpkgs.nixlore.dev>
In-Reply-To: <11062@nixpkgs.nixlore.dev>
References: <11062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11062/commits/ac97469edda8565affbffa84a09d268b959a95ec
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c5387d433a1e..e77c4eba9a93 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1277,6 +1277,25 @@ let
     };
   };
 
+  datadog = buildPythonPackage rec {
+    name = "${pname}-${version}";
+    pname = "datadog";
+    version = "0.10.0";
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/d/${pname}/${name}.tar.gz";
+      sha256 = "0y2if4jj43n5jis20imragvhhyhr840w4m1g7j7fxh9bn7h273zp";
+    };
+
+    buildInputs = with self; [ pillow tox mock six nose ];
+    propagatedBuildInputs = with self; [ requests2 decorator simplejson ];
+
+    meta = {
+      description = "The Datadog Python library ";
+      license = licenses.bsd;
+      homepage = https://github.com/DataDog/datadogpy;
+    };
+  };
+
   debian = buildPythonPackage rec {
     name = "${pname}-${version}";
     pname = "python-debian";
@@ -17086,7 +17105,7 @@ let
       license = licenses.bsd3;
       maintainer = with maintainers; [ fridh ];
     };
-    
+
     # Many tests fail when using latest numpy and pandas.
     # See also https://github.com/statsmodels/statsmodels/issues/2602
     doCheck = false;
