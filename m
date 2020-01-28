From: "Farkas, Arnold" <arnold.farkas@worldquant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pypattyrn: init at 1.2
Date: Tue, 28 Jan 2020 09:46:31 +0000
Message-ID: <78682.patch.3e18362927a5@nixpkgs.nixlore.dev>
In-Reply-To: <78682@nixpkgs.nixlore.dev>
References: <78682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78682/commits/3e18362927a5c554186897129c3554df92d57150
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pypattyrn/default.nix      | 20 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/python-modules/pypattyrn/default.nix

diff --git a/pkgs/development/python-modules/pypattyrn/default.nix b/pkgs/development/python-modules/pypattyrn/default.nix
new file mode 100644
index 000000000000..4132f677b1e0
--- /dev/null
+++ b/pkgs/development/python-modules/pypattyrn/default.nix
@@ -0,0 +1,20 @@
+{ lib, buildPythonPackage, fetchFromGitHub }:
+
+buildPythonPackage rec {
+  pname = "pypattyrn";
+  version = "1.2";
+  
+  src = fetchFromGitHub {
+    owner = "tylerlaberge";
+	repo = "PyPattyrn";
+    rev = "v${version}";
+    sha256 = "1cyan39h9wh0piycp2s9vbqp4066acny3aa24y55cvgh51sqcm0v";
+  };
+    
+  meta = with lib; {
+    description = "Design Pattern Templates for Python";
+    homepage = "https://github.com/tylerlaberge/PyPattyrn";
+    license = licenses.mit;
+    maintainers = [ maintainers.arnoldfarkas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index df480391e13d..0d6db42235a4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4887,6 +4887,8 @@ in {
 
   pyotp = callPackage ../development/python-modules/pyotp { };
 
+  pypattyrn = callPackage ../development/python-modules/pypattyrn { };
+
   pyproj = callPackage ../development/python-modules/pyproj { };
 
   pyqrcode = callPackage ../development/python-modules/pyqrcode { };
