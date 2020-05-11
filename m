From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python.pkgs.sonopy: init at 0.1.2
Date: Mon, 11 May 2020 20:19:41 +0000
Message-ID: <87621.patch.d2c5248b4daf@nixpkgs.nixlore.dev>
In-Reply-To: <87621@nixpkgs.nixlore.dev>
References: <87621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87621/commits/d2c5248b4daf40b4bb232fc0852626bc843b8229
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed for mycroft-precise.
---
 .../python-modules/sonopy/default.nix         | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/sonopy/default.nix

diff --git a/pkgs/development/python-modules/sonopy/default.nix b/pkgs/development/python-modules/sonopy/default.nix
new file mode 100644
index 000000000000..20b8be40ded2
--- /dev/null
+++ b/pkgs/development/python-modules/sonopy/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, numpy
+, scipy
+}:
+
+buildPythonPackage rec {
+  pname = "sonopy";
+  version = "0.1.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0i8chwx26b84i4p8xpqvixfalm4532hz72njnhxiiwgmbc2jrkfp";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+    scipy
+  ];
+
+  meta = with lib; {
+    description = "A simple audio feature extraction library";
+    homepage = "https://github.com/MycroftAI/sonopy";
+    maintainers = with maintainers; [ timokau ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 61067b134b9a..6b1dbe7c220b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1531,6 +1531,8 @@ in {
 
   softlayer = callPackage ../development/python-modules/softlayer { };
 
+  sonopy = callPackage ../development/python-modules/sonopy { };
+
   sparse = callPackage ../development/python-modules/sparse { };
 
   spglib = callPackage ../development/python-modules/spglib { };
