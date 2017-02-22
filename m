From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pythonPackages.Pyphen: init at 0.9.4
Date: Wed, 22 Feb 2017 13:33:18 +0000
Message-ID: <23077.patch.e8b97c6f23f6@nixpkgs.nixlore.dev>
In-Reply-To: <23077@nixpkgs.nixlore.dev>
References: <23077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23077/commits/e8b97c6f23f634abef6bec74d4832301f6ff98eb
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyphen/default.nix         | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyphen/default.nix

diff --git a/pkgs/development/python-modules/pyphen/default.nix b/pkgs/development/python-modules/pyphen/default.nix
new file mode 100644
index 000000000000..c020d528cec6
--- /dev/null
+++ b/pkgs/development/python-modules/pyphen/default.nix
@@ -0,0 +1,25 @@
+{ lib
+, fetchurl
+, buildPythonPackage
+}:
+
+let
+  pname = "Pyphen";
+  version = "0.9.4";
+in buildPythonPackage rec {
+  name = "${pname}-${version}";
+
+  src = fetchurl {
+    url = "mirror://pypi/${builtins.substring 0 1 pname}/${pname}/${name}.tar.gz";
+    sha256 = "abfa9a0ab055341f6e250c1a6bef395c3a06f0e4cba216eeef37f617b32c0bd7";
+  };
+
+  # No tests included
+  doCheck = false;
+
+  meta = {
+    description = "Pure Python module to hyphenate text";
+    homepage = https://github.com/Kozea/Pyphen;
+    license = with lib.licenses; [ gpl2 lgpl21 mpl11 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5dbf2d08ecd6..62246335fdab 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18838,6 +18838,8 @@ in {
     };
   };
 
+  Pyphen = callPackage ../development/python-modules/pyphen {};
+
   pysftp = buildPythonPackage rec {
     name = "pysftp-${version}";
     version = "0.2.9";
