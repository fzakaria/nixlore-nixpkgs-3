From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/24] pythonPackages.viewstate: init at 0.4.3
Date: Sat, 28 Dec 2019 09:25:09 +0000
Message-ID: <76597.patch.cda85340e177@nixpkgs.nixlore.dev>
In-Reply-To: <76597@nixpkgs.nixlore.dev>
References: <76597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76597/commits/cda85340e177bab6e7c3d80f4a243d0ed59297bb
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/viewstate/default.nix      | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/viewstate/default.nix

diff --git a/pkgs/development/python-modules/viewstate/default.nix b/pkgs/development/python-modules/viewstate/default.nix
new file mode 100644
index 000000000000..cd7cf61ba076
--- /dev/null
+++ b/pkgs/development/python-modules/viewstate/default.nix
@@ -0,0 +1,25 @@
+{ buildPythonPackage
+, fetchPypi
+, lib
+}:
+
+buildPythonPackage rec {
+  pname = "viewstate";
+  version = "0.4.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1p5p5cp76m04klp7awyx8knqrd5sklgl9lvqirrbsdvkkig2fsl5";
+  };
+
+  doCheck = false;
+
+  meta = {
+    description = ".NET viewstate decoder";
+    homepage = "https://github.com/yuvadm/viewstate";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      kamadorueda
+    ];
+  };
+}
