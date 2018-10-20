From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] python3.pkgs.akismet: init at 1.0.1
Date: Sat, 20 Oct 2018 00:10:58 +0000
Message-ID: <48726.patch.af36428ac2c8@nixpkgs.nixlore.dev>
In-Reply-To: <48726@nixpkgs.nixlore.dev>
References: <48726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48726/commits/af36428ac2c89c2573f7b1ed611f2bbba85eed3f
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/akismet/default.nix        | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/akismet/default.nix

diff --git a/pkgs/development/python-modules/akismet/default.nix b/pkgs/development/python-modules/akismet/default.nix
new file mode 100644
index 000000000000..c71bad70bb72
--- /dev/null
+++ b/pkgs/development/python-modules/akismet/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, requests
+, mock
+}:
+
+buildPythonPackage rec {
+  pname = "akismet";
+  version = "1.0.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1a5fxy2dv4pj7bnjh9rjqk9zzygjgr00f03ry8pvddghjrc18f7h";
+  };
+
+  propagatedBuildInputs = [
+    requests
+  ];
+
+  checkInputs = [
+    mock
+  ];
+
+  doCheck = false; # requires API keys and online access
+
+  meta = with lib; {
+    description = "Python interface to the Akismet spam-filtering API";
+    homepage = https://github.com/ubernostrum/akismet;
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ jtojnar ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 160979ad22a5..99a58ba26a61 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5159,6 +5159,8 @@ in {
 
   aiohue = callPackage ../development/python-modules/aiohue { };
 
+  akismet = callPackage ../development/python-modules/akismet { };
+
   PyMVGLive = callPackage ../development/python-modules/pymvglive { };
 
   coinmarketcap = callPackage ../development/python-modules/coinmarketcap { };
