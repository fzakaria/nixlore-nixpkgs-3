From: "Jean-Philippe Bernardy" <jeanphilippe.bernardy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pythonPackages.smart_open: init at 1.5.3
Date: Mon, 12 Jun 2017 08:27:57 +0000
Message-ID: <26525.patch.4b3e5c9beac6@nixpkgs.nixlore.dev>
In-Reply-To: <26525@nixpkgs.nixlore.dev>
References: <26525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26525/commits/4b3e5c9beac6c874dce36d6dcd6cc01ae4f127d2
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/smart_open/default.nix     | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/smart_open/default.nix

diff --git a/pkgs/development/python-modules/smart_open/default.nix b/pkgs/development/python-modules/smart_open/default.nix
new file mode 100644
index 000000000000..dbc3889406f0
--- /dev/null
+++ b/pkgs/development/python-modules/smart_open/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildPythonPackage
+, isPy3k
+, fetchPypi
+, boto
+, bz2file
+, moto
+, requests
+, responses
+}:
+
+buildPythonPackage rec {
+  pname = "smart_open";
+  name = "${pname}-${version}";
+  version = "1.5.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0m5j71f7f36s17v4mwv0bxg4azknvcy82rbjp28b4vifrjd6dm7s";
+  };
+
+  propagatedBuildInputs = [ boto bz2file requests responses moto ];
+  meta = {
+    license = lib.licenses.mit;
+    description = "smart_open is a Python 2 & Python 3 library for efficient streaming of very large file";
+    maintainers = with lib.maintainers; [ jpbernardy ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e38036ca6c74..bf5184ca6066 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -30485,6 +30485,8 @@ EOF
 
   bz2file =  callPackage ../development/python-modules/bz2file { };
 
+  smart_open =  callPackage ../development/python-modules/smart_open { };
+
 });
 
 in fix' (extends overrides packages)
