From: "Farkas, Arnold" <arnold.farkas@worldquant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.inotify: init at 0.2.10
Date: Tue, 28 Jan 2020 09:42:16 +0000
Message-ID: <78676.patch.fa256b53bf60@nixpkgs.nixlore.dev>
In-Reply-To: <78676@nixpkgs.nixlore.dev>
References: <78676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78676/commits/fa256b53bf6066f6fe5071f8163cfd115caea250
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/inotify/default.nix        | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/inotify/default.nix

diff --git a/pkgs/development/python-modules/inotify/default.nix b/pkgs/development/python-modules/inotify/default.nix
new file mode 100644
index 000000000000..50a5b87de79e
--- /dev/null
+++ b/pkgs/development/python-modules/inotify/default.nix
@@ -0,0 +1,21 @@
+{ lib, buildPythonPackage, fetchPypi, nose }:
+
+buildPythonPackage rec {
+  pname = "inotify";
+  version = "0.2.10";
+  
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "974a623a338482b62e16d4eb705fb863ed33ec178680fc3e96ccdf0df6c02a07";
+  };
+    
+  propagatedBuildInputs = [ nose ];
+	
+  meta = with lib; {
+    description = "Adapter to Linux kernel support for inotify directory-watching";
+    homepage = "https://github.com/dsoprea/PyInotify";
+    license = licenses.gpl2;
+    maintainers = [ maintainers.arnoldfarkas ];
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index df480391e13d..4d2538057148 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -777,6 +777,8 @@ in {
 
   imutils = callPackage ../development/python-modules/imutils { };
 
+  inotify = callPackage ../development/python-modules/inotify { };
+
   inotify-simple = callPackage ../development/python-modules/inotify-simple { };
 
   intake = callPackage ../development/python-modules/intake { };
