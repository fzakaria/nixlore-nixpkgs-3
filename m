From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] modulegraph: init at 0.13
Date: Thu, 12 Jan 2017 08:29:08 +0000
Message-ID: <21829.patch.b4b27f219f08@nixpkgs.nixlore.dev>
In-Reply-To: <21829@nixpkgs.nixlore.dev>
References: <21829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21829/commits/b4b27f219f088560602ac041e0bedec50276ff2d
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 61b8603d1445..fe646cdb34de 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14529,6 +14529,25 @@ in {
     };
   };
 
+  modulegraph = buildPythonPackage rec {
+    name = "modulegraph-0.13";
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/m/modulegraph/${name}.tar.gz";
+      sha256 = "1fp58318n7rabxakis5cw4z2lcyimsp167hlfl6y0mvf7zx8dxai";
+    };
+
+    doCheck = false;
+
+    propagatedBuildInputs = with self; [ altgraph ];
+
+    meta = {
+      description = "Python module dependency analysis tool";
+      homepage = https://bitbucket.org/ronaldoussoren/modulegraph;
+      license = licenses.mit;
+    };
+  };
+
   moviepy = buildPythonPackage rec {
     name = "moviepy-${version}";
     version = "0.2.2.11";
