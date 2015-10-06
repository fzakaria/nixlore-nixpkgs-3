From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages ipywidgets: init at 4.0.2
Date: Tue, 06 Oct 2015 15:39:37 +0000
Message-ID: <10256.patch.01acee19e031@nixpkgs.nixlore.dev>
In-Reply-To: <10256@nixpkgs.nixlore.dev>
References: <10256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10256/commits/01acee19e031fd46ec094b8ae3dab15658e313a4
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 00b67937145e..f295e5d97887 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7378,6 +7378,25 @@ let
   };
 
 
+  ipywidgets = buildPythonPackage rec {
+    version = "4.0.2";
+    name = "ipywidgets-${version}";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/i/ipywidgets/${name}.tar.gz";
+      sha256 = "1afwddaslf62ba75679s059z36zfamcx454q2lgd97xqsp30hqmf";
+    };
+
+    propagatedBuildInputs = with self; [ipython ipykernel traitlets notebook];
+
+    meta = {
+      description = "IPython HTML widgets for Jupyter";
+      homepage = http://ipython.org/;
+      license = licenses.bsd3;
+      maintainers = with maintainers; [ fridh ];
+    };
+  };
+
   ipaddr = buildPythonPackage rec {
     name = "ipaddr-2.1.10";
     disabled = isPy3k;
