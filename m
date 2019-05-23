From: "Roman Kuznetsov" <roman@kuznero.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] pythonPackages.sshtunnel: init at 0.1.4
Date: Thu, 23 May 2019 22:12:38 +0000
Message-ID: <61977.patch.77a11f4047dc@nixpkgs.nixlore.dev>
In-Reply-To: <61977@nixpkgs.nixlore.dev>
References: <61977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61977/commits/77a11f4047dce5c86feac51d19336e6437882cd4
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sshtunnel/default.nix      | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/sshtunnel/default.nix

diff --git a/pkgs/development/python-modules/sshtunnel/default.nix b/pkgs/development/python-modules/sshtunnel/default.nix
new file mode 100644
index 000000000000..309b1db72292
--- /dev/null
+++ b/pkgs/development/python-modules/sshtunnel/default.nix
@@ -0,0 +1,29 @@
+{ stdenv
+, buildPythonPackage
+, python
+, fetchPypi
+, paramiko
+}:
+
+buildPythonPackage rec {
+  pname = "sshtunnel";
+  version = "0.1.4";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0xhdqj8ych976xi847k4m7llnvlnwbn9n0iik97adbyk3cdf96pj";
+  };
+
+  buildInputs = [
+    paramiko
+  ];
+
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "SSH tunnels to remote server";
+    license = licenses.mit;
+    maintainers = with maintainers; [ kuznero ];
+    homepage = https://github.com/pahaz/sshtunnel;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e4958e7fee53..8d142bec2993 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1082,6 +1082,8 @@ in {
 
   asyncssh = callPackage ../development/python-modules/asyncssh { };
 
+  sshtunnel = callPackage ../development/python-modules/sshtunnel { };
+
   python-fontconfig = callPackage ../development/python-modules/python-fontconfig { };
 
   funcsigs = callPackage ../development/python-modules/funcsigs { };
