From: "Patrice Clement" <monsieurp@gentoo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pydf: init at 12
Date: Thu, 25 Apr 2019 22:21:15 +0000
Message-ID: <60236.patch.4eaada7e220e@nixpkgs.nixlore.dev>
In-Reply-To: <60236@nixpkgs.nixlore.dev>
References: <60236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60236/commits/4eaada7e220edcf10e7b5c7fd52f85392962ef9a
X-GitHub-Login: monsieurp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pydf/default.nix | 18 ++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/applications/misc/pydf/default.nix

diff --git a/pkgs/applications/misc/pydf/default.nix b/pkgs/applications/misc/pydf/default.nix
new file mode 100644
index 000000000000..bfbee1bea24d
--- /dev/null
+++ b/pkgs/applications/misc/pydf/default.nix
@@ -0,0 +1,18 @@
+{ stdenv, python3Packages }:
+
+python3Packages.buildPythonPackage rec {
+  pname = "pydf";
+  version = "12";
+
+  src = python3Packages.fetchPypi {
+    inherit pname version;
+    sha256 = "7f47a7c3abfceb1ac04fc009ded538df1ae449c31203962a1471a4eb3bf21439";
+  };
+
+  meta = with stdenv.lib; {
+    description = "colourised df(1)-clone";
+    homepage = http://kassiopeia.juls.savba.sk/~garabik/software/pydf/;
+    license = licenses.publicDomain;
+    maintainers = with maintainers; [ monsieurp ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 06db8f150b5f..98a32a4524ac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5234,6 +5234,8 @@ in
 
   pydb = callPackage ../development/tools/pydb { };
 
+  pydf = callPackage ../applications/misc/pydf { };
+
   pygmentex = callPackage ../tools/typesetting/pygmentex { };
 
   pythonIRClib = pythonPackages.pythonIRClib;
