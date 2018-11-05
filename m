From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/21] pythonPackages.ipyvolume: init at 0.5.1
Date: Mon, 05 Nov 2018 22:54:53 +0000
Message-ID: <49807.patch.c6e777c8833e@nixpkgs.nixlore.dev>
In-Reply-To: <49807@nixpkgs.nixlore.dev>
References: <49807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49807/commits/c6e777c8833e1cf0ea6bcf0a8061019faa3ac1d6
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ipyvolume/default.nix      | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/ipyvolume/default.nix

diff --git a/pkgs/development/python-modules/ipyvolume/default.nix b/pkgs/development/python-modules/ipyvolume/default.nix
new file mode 100644
index 000000000000..513cbcd81b8a
--- /dev/null
+++ b/pkgs/development/python-modules/ipyvolume/default.nix
@@ -0,0 +1,44 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, pythreejs
+, requests
+, ipywebrtc
+, pillow
+, traitlets
+, traittypes
+, numpy
+, ipywidgets
+, pytest
+}:
+
+buildPythonPackage rec {
+  pname = "ipyvolume";
+  version = "0.5.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "2463e8d6eee296f45a651464042cd1e0b35a961c846726fc0c928ff44d374c61";
+  };
+
+  passthru = {
+    jupyterlabExtensions = [ "ipyvolume" "jupyter-threejs" "@jupyter-widgets/jupyterlab-manager" ];
+  };
+
+  checkInputs = [ pytest ];
+  propagatedBuildInputs = [ pythreejs requests ipywebrtc pillow traitlets traittypes numpy ipywidgets ];
+
+  # tests require network
+  doCheck = false;
+
+  checkPhase = ''
+    HOME=$(mktemp -d) pytest ipyvolume
+  '';
+
+  meta = with stdenv.lib; {
+    description = "IPython widget for rendering 3d volumes";
+    homepage = https://github.com/maartenbreddels/ipyvolume;
+    license = licenses.mit;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 46c10f438bc0..5a8aa587acf7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2566,6 +2566,8 @@ in {
 
   ipydatawidgets = callPackage ../development/python-modules/ipydatawidgets { };
 
+  ipyvolume = callPackage ../development/python-modules/ipyvolume { };
+
   ipywidgets = callPackage ../development/python-modules/ipywidgets { };
 
   ipywebrtc = callPackage ../development/python-modules/ipywebrtc { };
