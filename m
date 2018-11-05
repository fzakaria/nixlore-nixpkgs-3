From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/21] pythonPackages.jupyterlab-git: init at 0.3.0
Date: Mon, 05 Nov 2018 22:54:59 +0000
Message-ID: <49807.patch.dba4ef632eac@nixpkgs.nixlore.dev>
In-Reply-To: <49807@nixpkgs.nixlore.dev>
References: <49807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49807/commits/dba4ef632eaca8ebdf24a4308eb414ed708c8594
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jupyterlab-git/default.nix | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/jupyterlab-git/default.nix

diff --git a/pkgs/development/python-modules/jupyterlab-git/default.nix b/pkgs/development/python-modules/jupyterlab-git/default.nix
new file mode 100644
index 000000000000..a8c656465ceb
--- /dev/null
+++ b/pkgs/development/python-modules/jupyterlab-git/default.nix
@@ -0,0 +1,32 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, psutil
+, notebook
+, pytest
+, mock
+}:
+
+buildPythonPackage rec {
+  pname = "jupyterlab_git";
+  version = "0.3.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "8a58655019ee5d1f5849d27ac69f3b518bfb5920466a8b68b9ca246d1070e8d4";
+  };
+
+  passthru = {
+    jupyterlabExtensions = [ "@jupyterlab/git" ];
+  };
+
+  checkInputs = [ pytest mock ];
+  propagatedBuildInputs = [ psutil notebook ];
+
+  meta = with stdenv.lib; {
+    description = "A server extension for JupyterLab's git extension";
+    homepage = https://github.com/jupyterlab/jupyterlab-git;
+    license = licenses.bsd3;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
