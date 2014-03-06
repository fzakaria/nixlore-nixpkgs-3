From: "Dario Bertini" <berdario@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Added ansible python package
Date: Thu, 06 Mar 2014 11:26:17 +0000
Message-ID: <1886.patch.4bee56faa083@nixpkgs.nixlore.dev>
In-Reply-To: <1886@nixpkgs.nixlore.dev>
References: <1886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1886/commits/4bee56faa083796b84ab1fd6381f9e3f2cbb8af0
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1afadd1a2760..aca441f5e4d2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -344,6 +344,31 @@ pythonPackages = modules // import ./python-packages-generated.nix {
     };
   };
 
+  ansible = buildPythonPackage rec {
+    name = "ansible-1.4.5";
+
+    src = fetchurl {
+      url = "http://pypi.python.org/packages/source/a/ansible/${name}.tar.gz";
+      md5 = "87d3d679e695d10cee35a204e04eb6a8";
+    };
+
+    propagatedBuildInputs = [paramiko jinja2 pyyaml];
+
+    installCommand = ''
+      export ANSIBLE_LIBRARY="$out/share/ansible";
+      ${python}/bin/${python.executable} setup.py install --prefix="$out"
+    '';
+
+    postInstall = ''wrapProgram "$out/bin/ansible" --set ANSIBLE_LIBRARY "$out/share/ansible"'';
+
+    doCheck = false;
+
+    meta = {
+      homepage = "https://pypi.python.org/pypi/ansible/";
+      description = "Radically simple IT automation";
+    };
+  };
+
 
   anyjson = buildPythonPackage rec {
     name = "anyjson-0.3.1";
