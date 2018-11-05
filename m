From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/21] pythonPackages.ipywebrtc: init at 0.4.1
Date: Mon, 05 Nov 2018 22:54:48 +0000
Message-ID: <49807.patch.99bc744e0827@nixpkgs.nixlore.dev>
In-Reply-To: <49807@nixpkgs.nixlore.dev>
References: <49807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49807/commits/99bc744e0827cb2b90b996431ca60e0ef427558a
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ipywebrtc/default.nix      | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/ipywebrtc/default.nix

diff --git a/pkgs/development/python-modules/ipywebrtc/default.nix b/pkgs/development/python-modules/ipywebrtc/default.nix
new file mode 100644
index 000000000000..e819ec31b507
--- /dev/null
+++ b/pkgs/development/python-modules/ipywebrtc/default.nix
@@ -0,0 +1,32 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, ipywidgets
+, pytest
+}:
+
+buildPythonPackage rec {
+  pname = "ipywebrtc";
+  version = "0.4.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "f43679b11ef3b3801fd0a81523d917f93ac1fcd5a52e5f5cf6031bf1d65774ca";
+  };
+
+  passthru = {
+    jupyterlabExtensions = [ "jupyter-webrtc" ];
+  };
+
+  propagatedBuildInputs = [ ipywidgets ];
+
+  # tests are disabled on release
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "WebRTC for Jupyter notebook/lab";
+    homepage = http://jupyter.org;
+    license = licenses.mit;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9e1263f21498..ea8834629332 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2562,6 +2562,8 @@ in {
 
   ipywidgets = callPackage ../development/python-modules/ipywidgets { };
 
+  ipywebrtc = callPackage ../development/python-modules/ipywebrtc { };
+
   ipaddr = callPackage ../development/python-modules/ipaddr { };
 
   ipaddress = callPackage ../development/python-modules/ipaddress { };
