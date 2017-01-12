From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] altgraph: init at 0.13
Date: Thu, 12 Jan 2017 08:29:06 +0000
Message-ID: <21829.patch.9e15f3de79c6@nixpkgs.nixlore.dev>
In-Reply-To: <21829@nixpkgs.nixlore.dev>
References: <21829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21829/commits/9e15f3de79c6a6ea1c37eb3176cc01dbd0661bbe
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2cdb2e9f3cdb..1fa534ebec0e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -750,6 +750,21 @@ in {
     };
   };
 
+  altgraph = buildPythonPackage rec {
+    name = "altgraph-0.13";
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/a/altgraph/${name}.tar.gz";
+      sha256 = "0s5yfy9k6r3g7mh7578krg1xcrb5d5j7myjaz78iimwqapcfj445";
+    };
+
+    meta = with stdenv.lib; {
+      description = "Python graph (network) package";
+      homepage = "http://pythonhosted.org/altgraph/";
+      license = licenses.mit;
+    };
+  };
+
   almir = buildPythonPackage rec {
     name = "almir-0.1.8";
 
