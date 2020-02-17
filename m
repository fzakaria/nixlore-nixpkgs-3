From: "Farkas, Arnold" <arnold.farkas@worldquant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pythonPackages.port-for: init at 0.4
Date: Mon, 17 Feb 2020 09:07:34 +0000
Message-ID: <80344.patch.3ef61d57c8ae@nixpkgs.nixlore.dev>
In-Reply-To: <80344@nixpkgs.nixlore.dev>
References: <80344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80344/commits/3ef61d57c8aea030de3c56217138a76d3606d39f
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/port-for/default.nix       | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100755 pkgs/development/python-modules/port-for/default.nix

diff --git a/pkgs/development/python-modules/port-for/default.nix b/pkgs/development/python-modules/port-for/default.nix
new file mode 100755
index 000000000000..d81cc2f5953b
--- /dev/null
+++ b/pkgs/development/python-modules/port-for/default.nix
@@ -0,0 +1,27 @@
+{ lib, buildPythonPackage, fetchPypi, mock, pytest, urllib3 }:
+
+buildPythonPackage rec {
+  pname = "port-for";
+  version = "0.4";
+  
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "47b5cb48f8e036497cd73b96de305cecb4070e9ecbc908724afcbd2224edccde";
+  };
+  
+  propagatedBuildInputs = [ urllib3 ];
+  
+  # old dependency is used
+  patchPhase = ''
+    substituteInPlace port_for/_download_ranges.py --replace "urllib2" "urllib3" 
+  '';
+  
+  checkInputs = [ mock pytest ];
+  
+  meta = with lib; {
+    description = "Utility that helps with local TCP ports managment";
+    homepage = "https://github.com/kmike/port-for";
+    license = licenses.mit;
+    maintainers = [ maintainers.arnoldfarkas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2f61a32f4f2a..be280dbad8c6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4730,6 +4730,8 @@ in {
 
   portend = callPackage ../development/python-modules/portend { };
 
+  port-for = callPackage ../development/python-modules/port-for { };
+
   powerline = callPackage ../development/python-modules/powerline { };
 
   pox = callPackage ../development/python-modules/pox { };
