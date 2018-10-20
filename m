From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] python3.pkgs.python3-saml: init at 1.4.1
Date: Sat, 20 Oct 2018 00:10:52 +0000
Message-ID: <48726.patch.d0100ef26564@nixpkgs.nixlore.dev>
In-Reply-To: <48726@nixpkgs.nixlore.dev>
References: <48726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48726/commits/d0100ef265647dc5d7a3c64d3b880abf33acc451
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python3-saml/default.nix   | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/python3-saml/default.nix

diff --git a/pkgs/development/python-modules/python3-saml/default.nix b/pkgs/development/python-modules/python3-saml/default.nix
new file mode 100644
index 000000000000..decf74e266f0
--- /dev/null
+++ b/pkgs/development/python-modules/python3-saml/default.nix
@@ -0,0 +1,27 @@
+{ lib, buildPythonPackage, fetchPypi, defusedxml, isodate, xmlsec }:
+
+buildPythonPackage rec {
+  pname = "python3-saml";
+  version = "1.4.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0r6rcmh5ylmz65ji4sm650j5i2i25289ipd19awinr347sn5q8y8";
+  };
+
+  propagatedBuildInputs = [
+    defusedxml
+    isodate
+    xmlsec
+  ];
+
+  # Tests are missing (https://github.com/onelogin/python3-saml/issues/115)
+  doCheck = false;
+
+  meta = with lib; {
+    description = "OneLogin's SAML Python 3 Toolkit";
+    homepage = https://github.com/onelogin/python3-saml;
+    license = licenses.mit;
+    maintainers = with maintainers; [ jtojnar ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7626e47d629a..894012a72652 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -706,6 +706,8 @@ in {
 
   python-rapidjson = callPackage ../development/python-modules/python-rapidjson { };
 
+  python3-saml = callPackage ../development/python-modules/python3-saml { };
+
   python-sql = callPackage ../development/python-modules/python-sql { };
 
   python-stdnum = callPackage ../development/python-modules/python-stdnum { };
