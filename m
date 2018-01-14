From: "Jaakko Luttinen" <jaakko.luttinen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.versioneer: init at 0.18
Date: Sun, 14 Jan 2018 13:12:38 +0000
Message-ID: <33856.patch.f3c996e25d7e@nixpkgs.nixlore.dev>
In-Reply-To: <33856@nixpkgs.nixlore.dev>
References: <33856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33856/commits/f3c996e25d7e5f0c1c1e73046f3d6bf192fc2404
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/versioneer/default.nix     | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/versioneer/default.nix

diff --git a/pkgs/development/python-modules/versioneer/default.nix b/pkgs/development/python-modules/versioneer/default.nix
new file mode 100644
index 000000000000..a33286714173
--- /dev/null
+++ b/pkgs/development/python-modules/versioneer/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, buildPythonPackage, fetchPypi }:
+
+
+buildPythonPackage rec {
+
+  pname = "versioneer";
+  version = "0.18";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0dgkzg1r7mjg91xp81sv9z4mabyxl39pkd11jlc1200md20zglga";
+  };
+
+  # Couldn't get tests to work because, for instance, they used virtualenv and
+  # pip.
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "Version-string management for VCS-controlled trees";
+    homepage = https://github.com/warner/python-versioneer;
+    license = licenses.publicDomain;
+    maintainers = with maintainers; [ jluttine ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9c1cc710c13a..88217984051e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -23152,6 +23152,8 @@ EOF
     pyqt5 = self.pyqt56;
   };
 
+  versioneer = callPackage ../development/python-modules/versioneer { };
+
   vine = callPackage ../development/python-modules/vine { };
 
   wp_export_parser = buildPythonPackage rec {
