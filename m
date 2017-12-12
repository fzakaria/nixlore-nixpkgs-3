From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/39] openstackdocstheme: init at 1.17.0
Date: Tue, 12 Dec 2017 15:17:44 +0000
Message-ID: <32602.patch.d14a3419a5b1@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602/commits/d14a3419a5b1c47c736cf8f844006f75c7a0fc9c
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openstackdocstheme/default.nix            | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/openstackdocstheme/default.nix

diff --git a/pkgs/development/python-modules/openstackdocstheme/default.nix b/pkgs/development/python-modules/openstackdocstheme/default.nix
new file mode 100644
index 000000000000..2ea791c31ea3
--- /dev/null
+++ b/pkgs/development/python-modules/openstackdocstheme/default.nix
@@ -0,0 +1,29 @@
+{ lib, buildPythonPackage, fetchPypi, python
+, pbr
+, dulwich
+, sphinx
+}:
+buildPythonPackage rec {
+  pname = "openstackdocstheme";
+  version = "1.17.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1jnj8yi1lq4piapy57q6y48qzld1r74lsqrbvn97l13ib43hs93g";
+  };
+
+  propagatedBuildInputs = [ pbr dulwich ];
+
+  checkInputs = [ sphinx ];
+
+  preCheck = ''
+    sed -i '/hacking/d' test-requirements.txt
+  '';
+
+
+  meta = with lib;{
+    homepage = https://github.com/openstack/openstackdocstheme;
+    description = "Sphinx theme for RST-sourced documentation published to docs.openstack.org";
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 672651fc0949..0959ee7a5414 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13832,6 +13832,8 @@ in {
 
   oslo-config = callPackage ../development/python-modules/oslo-config { };
 
+  openstackdocstheme = callPackage ../development/python-modules/openstackdocstheme { };
+
   oslotest = buildPythonPackage rec {
     name = "oslotest-${version}";
     version = "2.18.0";
