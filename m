From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python.pkgs.voluptuous: init at 0.10.5
Date: Fri, 12 Jan 2018 00:05:09 +0000
Message-ID: <33760.patch.268b58ea9233@nixpkgs.nixlore.dev>
In-Reply-To: <33760@nixpkgs.nixlore.dev>
References: <33760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33760/commits/268b58ea9233c523d4ef308c2bb158b6f020b03c
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed by elasticsearch-curator.

(cherry picked from commit b513fc742038b50f348f30d6f833011630d20c04)
---
 .../python-modules/voluptuous/default.nix     | 20 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/python-modules/voluptuous/default.nix

diff --git a/pkgs/development/python-modules/voluptuous/default.nix b/pkgs/development/python-modules/voluptuous/default.nix
new file mode 100644
index 000000000000..250a0951d96c
--- /dev/null
+++ b/pkgs/development/python-modules/voluptuous/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, buildPythonPackage, fetchPypi, nose }:
+
+buildPythonPackage rec {
+  pname = "voluptuous";
+  version = "0.10.5";
+  name = "${pname}-${version}";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "15i3gaap8ilhpbah1ffc6q415wkvliqxilc6s69a4rinvkw6cx3s";
+  };
+
+  checkInputs = [ nose ];
+
+  meta = with stdenv.lib; {
+    description = "Voluptuous is a Python data validation library";
+    homepage = http://alecthomas.github.io/voluptuous/;
+    license = licenses.bsd3;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 29f2905dc930..7d5eb4f673f3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -27001,6 +27001,7 @@ EOF
 
   parse-type = callPackage ../development/python-modules/parse-type { };
 
+  voluptuous = callPackage ../development/python-modules/voluptuous { };
 });
 
 in fix' (extends overrides packages)
