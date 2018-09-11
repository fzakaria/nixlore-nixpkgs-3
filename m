From: "Daniel Poelzleithner" <git@poelzi.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pydrive: init at 1.3.1
Date: Tue, 11 Sep 2018 23:37:13 +0000
Message-ID: <46554.patch.33b4de42e987@nixpkgs.nixlore.dev>
In-Reply-To: <46554@nixpkgs.nixlore.dev>
References: <46554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46554/commits/33b4de42e987e405a18f3e7e146d68d106f41743
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pydrive/default.nix        | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/pydrive/default.nix

diff --git a/pkgs/development/python-modules/pydrive/default.nix b/pkgs/development/python-modules/pydrive/default.nix
new file mode 100644
index 000000000000..1bbfac6598d3
--- /dev/null
+++ b/pkgs/development/python-modules/pydrive/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, buildPythonPackage, fetchPypi, oauth2client, pyyaml, google_api_python_client }:
+
+buildPythonPackage rec {
+  pname = "PyDrive";
+  version = "1.3.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "83890dcc2278081c6e3f6a8da1f8083e25de0bcc8eb7c91374908c5549a20787";
+  };
+
+  propagatedBuildInputs = [ oauth2client pyyaml google_api_python_client ];
+
+  # does not work due missing secrets file
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/googledrive/PyDrive;
+    description = "PyDrive is a wrapper library of google-api-python-client that simplifies many common Google Drive API tasks";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ poelzi ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ed30f3aebc8b..4361d43fb755 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -420,6 +420,8 @@ in {
 
   pydbus = callPackage ../development/python-modules/pydbus { };
 
+  pydrive = callPackage ../development/python-modules/pydrive { };
+
   pydocstyle = callPackage ../development/python-modules/pydocstyle { };
 
   pyexiv2 = disabledIf isPy3k (toPythonModule (callPackage ../development/python-modules/pyexiv2 {}));
