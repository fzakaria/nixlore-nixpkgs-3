From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pydantic: init at 0.23
Date: Wed, 30 Jan 2019 00:12:13 +0000
Message-ID: <54907.patch.abbac54cdcde@nixpkgs.nixlore.dev>
In-Reply-To: <54907@nixpkgs.nixlore.dev>
References: <54907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54907/commits/abbac54cdcded64f041097e006c7d1e9ace9c331
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pydantic/default.nix       | 20 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/python-modules/pydantic/default.nix

diff --git a/pkgs/development/python-modules/pydantic/default.nix b/pkgs/development/python-modules/pydantic/default.nix
new file mode 100644
index 000000000000..0244656eeb34
--- /dev/null
+++ b/pkgs/development/python-modules/pydantic/default.nix
@@ -0,0 +1,20 @@
+{ buildPythonPackage, fetchPypi, lib, ujson, email_validator }:
+
+buildPythonPackage rec {
+  pname = "pydantic";
+  version = "0.23";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "13k8mysyrqp2jsd23sjv9r4lpkzrq2lbrnxkz36f3d56x421idsq";
+  };
+
+  buildInputs = [ ujson email_validator ];
+
+  meta = with lib; {
+    description = "Data validation and settings management using python type hinting";
+    homepage = https://pydantic-docs.helpmanual.io/;
+    license = licenses.mit;
+    maintainers = with maintainers; [ dtzWill ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 201ae974b910..d4820cb30ec9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3772,6 +3772,8 @@ in {
 
   pycurl2 = callPackage ../development/python-modules/pycurl2 { };
 
+  pydantic = callPackage ../development/python-modules/pydantic { };
+
   pydispatcher = callPackage ../development/python-modules/pydispatcher { };
 
   pydot = callPackage ../development/python-modules/pydot {
