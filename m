From: "koral" <koral@mailoo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add package pythonPackages.pysnmi
Date: Sun, 05 Jun 2016 16:27:22 +0000
Message-ID: <16006.patch.fa853994afb3@nixpkgs.nixlore.dev>
In-Reply-To: <16006@nixpkgs.nixlore.dev>
References: <16006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16006/commits/fa853994afb3ea41956ca50ed751599050f58985
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c17b808f1676..a1fd2cc61ca3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18254,6 +18254,29 @@ in modules // {
     };
   });
 
+  pysmi = buildPythonPackage rec {
+    version = "0.0.7";
+    name = "pysmi-${version}";
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/p/pysmi/${name}.tar.gz";
+      sha256 = "05h1lv2a687b9qjc399w6728ildx7majbn338a0c4k3gw6wnv7wr";
+    };
+
+    propagatedBuildInputs = with self; [ ply ];
+
+    # ImportError: No module named pysnmp.smi.builder
+    doCheck = false;
+
+    meta = {
+      homepage = https://sourceforge.net/projects/pysmi/;
+      description = "A pure-Python implementation of SNMP/SMI MIB parsing and conversion library";
+      license = licenses.bsd2;
+      platforms = platforms.all;
+      maintainers = with maintainers; [ koral ];
+    };
+  };
+
   pysnmp = buildPythonPackage rec {
     version = "4.2.5";
     name = "pysnmp-${version}";
