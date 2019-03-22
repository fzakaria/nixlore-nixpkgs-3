From: "Mark Gardner" <mkg@vt.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pytricia: init at 2019-01-16
Date: Fri, 22 Mar 2019 19:46:36 +0000
Message-ID: <58144.patch.3659804a288c@nixpkgs.nixlore.dev>
In-Reply-To: <58144@nixpkgs.nixlore.dev>
References: <58144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58144/commits/3659804a288ccb6058520aa230717947783138e0
X-GitHub-Login: mkgvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packaged a library for fast IP address lookup in Python.
---
 .../python-modules/pytricia/default.nix       | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytricia/default.nix

diff --git a/pkgs/development/python-modules/pytricia/default.nix b/pkgs/development/python-modules/pytricia/default.nix
new file mode 100644
index 000000000000..a525a56cc236
--- /dev/null
+++ b/pkgs/development/python-modules/pytricia/default.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, buildPythonPackage
+, fetchFromGitHub
+}:
+
+buildPythonPackage rec {
+  pname = "pytricia";
+  version = "2019-01-16";
+
+  src = fetchFromGitHub {
+    owner = "jsommers";
+    repo = "pytricia";
+    rev = "4ba88f68c3125f789ca8cd1cfae156e1464bde87";
+    sha256 = "0qp5774xkm700g35k5c76pck8pdzqlyzbaqgrz76a1yh67s2ri8h";
+  };
+
+  doCheck = true;
+
+  meta = with stdenv.lib; {
+    description = "A library for fast IP address lookup in Python";
+    homepage = https://github.com/jsommers/pytricia;
+    license = licenses.lgpl3;
+    maintainers = with maintainers; [ mkg ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 20b77c87108c..8ed83ff65c71 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -792,6 +792,8 @@ in {
 
   pytimeparse =  callPackage ../development/python-modules/pytimeparse { };
 
+  pytricia = callPackage ../development/python-modules/pytricia { };
+
   PyWebDAV = callPackage ../development/python-modules/pywebdav { };
 
   pyxml = disabledIf isPy3k (callPackage ../development/python-modules/pyxml{ });
