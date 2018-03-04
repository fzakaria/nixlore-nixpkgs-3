From: "Xavier Naveira" <xavier.naveira@ooyala.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] pythonPackages.scp: init at 0.10.2
Date: Sun, 04 Mar 2018 14:14:43 +0000
Message-ID: <36293.patch.284c6a59908c@nixpkgs.nixlore.dev>
In-Reply-To: <36293@nixpkgs.nixlore.dev>
References: <36293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36293/commits/284c6a59908c234d3d82205e685af42effb050c3
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                           |  1 +
 .../python-modules/scp/default.nix            | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/scp/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 642ecf0b6080..bbd987fe14f1 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -774,6 +774,7 @@
   wyvie = "Elijah Rum <elijahrum@gmail.com>";
   xaverdh = "Dominik Xaver Hörl <hoe.dom@gmx.de>";
   xeji = "xeji <xeji@cat3.de>";
+  xnaveira = "Xavier Naveira <xnaveira@gmail.com>";
   xnwdd = "Guillermo NWDD <nwdd+nixos@no.team>";
   xurei = "Olivier Bourdoux <olivier.bourdoux@gmail.com>";
   xvapx = "Marti Serra <marti.serra.coscollano@gmail.com>";
diff --git a/pkgs/development/python-modules/scp/default.nix b/pkgs/development/python-modules/scp/default.nix
new file mode 100644
index 000000000000..0db9fd551564
--- /dev/null
+++ b/pkgs/development/python-modules/scp/default.nix
@@ -0,0 +1,29 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, pythonPackages
+, setuptools
+, paramiko
+}:
+
+buildPythonPackage rec {
+  pname = "scp";
+  version = "0.10.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "18f59e48df67fac0b069591609a0f4d50d781a101ddb8ec705f0c2e3501a8386";
+  };
+
+
+  buildInputs = [
+    paramiko
+  ];
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/jbardin/scp.py;
+    description = "scp module for paramiko";
+    license = licenses.lgpl3;
+    maintainers = with maintainers; [ xnaveira ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3e6f4fcdafc8..807734dc94b7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -452,6 +452,8 @@ in {
 
   python-sybase = callPackage ../development/python-modules/sybase {};
 
+  scp = callPackage ../development/python-modules/scp {};
+
   alot = buildPythonPackage rec {
     rev = "0.5.1";
     name = "alot-${rev}";
