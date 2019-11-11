From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patool: init at 1.12
Date: Mon, 11 Nov 2019 09:55:42 +0000
Message-ID: <73209.patch.c94ed8e835ea@nixpkgs.nixlore.dev>
In-Reply-To: <73209@nixpkgs.nixlore.dev>
References: <73209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73209/commits/c94ed8e835eaac8bc40d3af82bd7b100db03c8bc
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #64778.
---
 pkgs/tools/archivers/patool/default.nix | 20 ++++++++++++++++++++
 pkgs/top-level/python-packages.nix      |  3 ++-
 2 files changed, 22 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/archivers/patool/default.nix

diff --git a/pkgs/tools/archivers/patool/default.nix b/pkgs/tools/archivers/patool/default.nix
new file mode 100644
index 000000000000..dc72fbc63317
--- /dev/null
+++ b/pkgs/tools/archivers/patool/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, buildPythonPackage, fetchPypi }:
+
+buildPythonPackage rec {
+  pname = "patool";
+  version = "1.12";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "15qhrc2fl82pyp9w5s2s7d5cihm0zi988qpmysyfsfz1pzw0q673";
+  };
+
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = "https://wummel.github.io/patool";
+    description = "Portable command line archive file manager";
+    license = licenses.gpl3;
+    maintainers = [ maintainers.filalex77 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f9df5646d8eb..84fc2114fbc7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4285,6 +4285,8 @@ in {
   else
     callPackage ../development/python-modules/path.py/2.nix { };
 
+  patool = callPackage ../tools/archivers/patool { };
+
   paypalrestsdk = callPackage ../development/python-modules/paypalrestsdk { };
 
   pbr = callPackage ../development/python-modules/pbr { };
@@ -6456,7 +6458,6 @@ in {
   hcloud = callPackage ../development/python-modules/hcloud { };
 
   managesieve = callPackage ../development/python-modules/managesieve { };
-
 });
 
 in fix' (extends overrides packages)
