From: "Alois Cochard" <alois.cochard@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkdocs: init at 0.16.0.
Date: Wed, 07 Dec 2016 10:05:26 +0000
Message-ID: <20970.patch.f2aa15ed4724@nixpkgs.nixlore.dev>
In-Reply-To: <20970@nixpkgs.nixlore.dev>
References: <20970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20970/commits/f2aa15ed4724a4e946c4246e25eb7c710508b9c8
X-GitHub-Login: aloiscochard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 32 ++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d769053f0f84..17776bff7b34 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16579,6 +16579,38 @@ in {
     };
   };
 
+  livereload = buildPythonPackage rec {
+    name = "livereload-2.5.0";
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/l/livereload/${name}.tar.gz";
+      sha256 = "bc708b46e22dff243c02e709c636ffeb8a64cdd019c95a215304e6ce183c4859";
+    };
+    propagatedBuildInputs = with self; [ six tornado ];
+    buildInputs = [ ];
+    meta = with pkgs.stdenv.lib; {
+      description = "LiveReload";
+      homepage = "https://github.com/lepture/python-livereload";
+      license = licenses.bsd3;
+      maintainers = with maintainers; [ aloiscochard ];
+    };
+  };
+
+  mkdocs = buildPythonPackage rec {
+    name = "mkdocs-0.16.0";
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/m/mkdocs/${name}.tar.gz";
+      sha256 = "ab674a1545713af8e2542f3732aa1cc84a233ac008aa1cab81ebab7b7a56bdf7";
+    };
+    propagatedBuildInputs = with self; [ pyyaml markdown click livereload pyramid_jinja2 ];
+    buildInputs = [ ];
+    meta = with pkgs.stdenv.lib; {
+      description = "Project documentation with Markdown.";
+      homepage = "http://www.mkdocs.org/";
+      license = licenses.bsd3;
+      maintainers = with maintainers; [ aloiscochard ];
+    };
+  };
+
   pycadf = buildPythonPackage rec {
     name = "pycadf-${version}";
     version = "1.1.0";
