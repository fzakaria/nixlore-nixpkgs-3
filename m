From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] macholib: init at 1.8
Date: Thu, 12 Jan 2017 08:29:07 +0000
Message-ID: <21829.patch.99a5cd7af007@nixpkgs.nixlore.dev>
In-Reply-To: <21829@nixpkgs.nixlore.dev>
References: <21829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21829/commits/99a5cd7af0075564855dc49c1a32245caaf1ac75
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1fa534ebec0e..61b8603d1445 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14148,6 +14148,24 @@ in {
   };
 
 
+  macholib = buildPythonPackage rec {
+    name = "macholib-1.8";
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/m/macholib/${name}.tar.gz";
+      sha256 = "0ng58bs0b2fw0hp15cbfma1wg4v3xl40h11w9dal90knhn5rqg1j";
+    };
+
+    propagatedBuildInputs = with self; [ altgraph ];
+
+    meta = {
+      description = "Mach-O header analysis and editing";
+      homepage = https://bitbucket.org/ronaldoussoren/macholib;
+      license = licenses.mit;
+    };
+  };
+
+
   Mako = buildPythonPackage rec {
     name = "Mako-1.0.4";
 
