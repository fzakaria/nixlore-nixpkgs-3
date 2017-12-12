From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/39] ldappool: 1.0 -> 2.1.0
Date: Tue, 12 Dec 2017 15:17:46 +0000
Message-ID: <32602.patch.be85337ef588@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602/commits/be85337ef58894bfc62a2533813308bd8dceccb9
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ldappool/default.nix       | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 18 +--------
 2 files changed, 39 insertions(+), 17 deletions(-)
 create mode 100644 pkgs/development/python-modules/ldappool/default.nix

diff --git a/pkgs/development/python-modules/ldappool/default.nix b/pkgs/development/python-modules/ldappool/default.nix
new file mode 100644
index 000000000000..c264db3baff3
--- /dev/null
+++ b/pkgs/development/python-modules/ldappool/default.nix
@@ -0,0 +1,38 @@
+{ lib, buildPythonPackage, fetchPypi, python
+, pbr
+, ldap
+, coverage
+, fixtures
+, sphinx
+, openstackdocstheme
+, testrepository
+, testresources
+, testtools
+}:
+
+buildPythonPackage rec {
+  pname = "ldappool";
+  version = "2.1.0";
+
+  src = fetchPypi {
+    inherit version pname;
+    sha256 = "1kx5l6ssxfk0h1s6bg0aydb67izdvhbmhqhvnz11jzr5zmzlxq7k";
+  };
+
+  # flake8 is pinned
+  # hacking is not packaged
+  postPatch = ''
+    sed -i 's/pyldap/python-ldap/' requirements.txt
+  '';
+  preCheck = ''
+    sed -i -e '/flake8-docstrings/d' -e '/hacking/d' test-requirements.txt
+  '';
+
+  propagatedBuildInputs = [ pbr ldap ];
+  checkInputs = [ coverage fixtures sphinx openstackdocstheme testrepository testresources testtools ];
+
+  meta = with lib; {
+    description = "A simple connector pool for python-ldap and related LDAP libraries";
+    homepage = "https://github.com/openstack/ldappool";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0959ee7a5414..1d60fe81c663 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13645,23 +13645,7 @@ in {
     ];
   };
 
-  ldappool = buildPythonPackage rec {
-    name = "ldappool-${version}";
-    version = "1.0";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/l/ldappool/${name}.tar.gz";
-      sha256 = "1akmzf51cjfvmd0nvvm562z1w9vq45zsx6fa72kraqgsgxhnrhqz";
-    };
-
-    # Judging from SyntaxError
-    disabled = isPy3k;
-
-    meta = with stdenv.lib; {
-      homepage = "https://github.com/mozilla-services/ldappool";
-    };
-  };
-
+  ldappool = callPackage ../development/python-modules/ldappool { };
 
   lz4 = buildPythonPackage rec {
     name = "lz4-0.8.2";
