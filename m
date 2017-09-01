From: "Peter Marheine" <peter@taricorp.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/23] portend: init at 1.8
Date: Fri, 01 Sep 2017 16:39:56 +0000
Message-ID: <28858.patch.3af514aa543a@nixpkgs.nixlore.dev>
In-Reply-To: <28858@nixpkgs.nixlore.dev>
References: <28858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28858/commits/3af514aa543a4c24126fe8499305b25f9137df09
X-GitHub-Login: tari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/portend/default.nix          | 17 +++++++++++++++++
 pkgs/top-level/python-packages.nix              |  1 +
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/development/python-modules/portend/default.nix

diff --git a/pkgs/development/python-modules/portend/default.nix b/pkgs/development/python-modules/portend/default.nix
new file mode 100644
index 000000000000..9b1c24f3f141
--- /dev/null
+++ b/pkgs/development/python-modules/portend/default.nix
@@ -0,0 +1,17 @@
+{ stdenv, buildPythonPackage, fetchurl, python }:
+
+with python.pkgs;
+
+buildPythonPackage rec {
+  pname = "portend";
+  name = "${pname}-${version}";
+  version = "1.8";
+
+  src = fetchurl {
+    url = "mirror://pypi/p/portend/${name}.tar.gz";
+    sha256 = "0qamvqpwpn29cbg2gi5pcnk1lrlhf9as507yd13hvija5jw1ksbx";
+  };
+
+  buildInputs = [ setuptools_scm pytest mock ];
+  propagatedBuildInputs = [ tempora ];
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b3af0dac9235..b7aa3cd1c085 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2812,6 +2812,7 @@ in {
   });
 
   cheroot = callPackage ../development/python-modules/cheroot {};
+  portend = callPackage ../development/python-modules/portend {};
 
   cjson = buildPythonPackage rec {
     name = "python-cjson-${version}";
