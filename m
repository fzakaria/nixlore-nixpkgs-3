From: "Shaun Sharples" <shaun.sharples@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pythonPackages.sabyenc: init at 3.3.2
Date: Thu, 22 Feb 2018 14:15:54 +0000
Message-ID: <35336.patch.bcb928cdee64@nixpkgs.nixlore.dev>
In-Reply-To: <35336@nixpkgs.nixlore.dev>
References: <35336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35336/commits/bcb928cdee6472525b5fccef99d9f640425402c9
X-GitHub-Login: bflyblue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sabyenc/default.nix        | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/sabyenc/default.nix

diff --git a/pkgs/development/python-modules/sabyenc/default.nix b/pkgs/development/python-modules/sabyenc/default.nix
new file mode 100644
index 000000000000..292d04927c33
--- /dev/null
+++ b/pkgs/development/python-modules/sabyenc/default.nix
@@ -0,0 +1,23 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, isPy3k
+}:
+
+buildPythonPackage rec {
+  pname = "sabyenc";
+  version = "3.3.2";
+
+  disabled = isPy3k;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "107gb8rzsk4ir0dcshvz1labammy8896v8byb7989x6pzapkikmj";
+  };
+
+  meta = {
+    homepage = https://github.com/sabnzbd/sabyenc;
+    description = "Python yEnc package optimized for use within SABnzbd";
+    license = lib.licenses.lgpl3;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8c2317ffa0eb..9acccedaa222 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21807,6 +21807,8 @@ EOF
   pysigset = callPackage ../development/python-modules/pysigset { };
 
   us = callPackage ../development/python-modules/us { };
+
+  sabyenc = callPackage ../development/python-modules/sabyenc { };
 });
 
 in fix' (extends overrides packages)
