From: "Farkas, Arnold" <arnold.farkas@worldquant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.argparse: init at 1.4.0
Date: Tue, 28 Jan 2020 09:38:01 +0000
Message-ID: <78672.patch.a8ba6a1b11fa@nixpkgs.nixlore.dev>
In-Reply-To: <78672@nixpkgs.nixlore.dev>
References: <78672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78672/commits/a8ba6a1b11fa675c917ba3f9645bfcb441e5ba6e
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/argparse/default.nix        | 18 ++++++++++++++++++
 pkgs/top-level/python-packages.nix             |  2 ++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/development/python-modules/argparse/default.nix

diff --git a/pkgs/development/python-modules/argparse/default.nix b/pkgs/development/python-modules/argparse/default.nix
new file mode 100644
index 000000000000..87483a767c9b
--- /dev/null
+++ b/pkgs/development/python-modules/argparse/default.nix
@@ -0,0 +1,18 @@
+{ lib, buildPythonPackage, fetchPypi }:
+
+buildPythonPackage rec {
+  pname = "argparse";
+  version = "1.4.0";
+  
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "62b089a55be1d8949cd2bc7e0df0bddb9e028faefc8c32038cc84862aefdd6e4";
+  };
+  
+  meta = with lib; {
+    description = "Create user friendly commandline interfaces";
+    homepage = https://github.com/ThomasWaldmann/argparse/;
+    license = licenses.psfl;
+    maintainers = [ maintainers.arnoldfarkas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index df480391e13d..3c0b5ff0a5d6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -189,6 +189,8 @@ in {
 
   aria2p = callPackage ../development/python-modules/aria2p { inherit (pkgs) aria2 poetry; };
 
+  argparse = callPackage ../development/python-modules/argparse { };
+
   arviz = callPackage ../development/python-modules/arviz { };
 
   asana = callPackage ../development/python-modules/asana { };
