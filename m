From: "Christopher Poole" <mail@christopherpoole.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] Added the traitsui Python package.
Date: Thu, 09 Oct 2014 07:08:30 +0000
Message-ID: <4430.patch.1d897edc76f0@nixpkgs.nixlore.dev>
In-Reply-To: <4430@nixpkgs.nixlore.dev>
References: <4430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4430/commits/1d897edc76f00418d5ac2d8634c5a81ce840a1c1
X-GitHub-Login: christopherpoole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d38e62e0fe2f..f93f1d23fe44 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9524,6 +9524,18 @@ let
   };
 
 
+  traitsui = buildPythonPackage {
+    name = "traitsui";
+    version = "4.4.0";
+    src = fetchurl {
+      url = "https://pypi.python.org/packages/source/t/traitsui/traitsui-4.4.0.tar.gz";
+      md5 = "71aaf7f5b9b76e5f288252e090d29a63";
+    };
+    buildInputs = [ traits pyface ];
+    propagatedBuildInputs = [ traits pyface ];
+  };
+
+
   transaction = buildPythonPackage rec {
     name = "transaction-${version}";
     version = "1.4.3";
