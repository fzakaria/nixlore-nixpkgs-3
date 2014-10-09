From: "Christopher Poole" <mail@christopherpoole.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] Added the apptools Python package.
Date: Thu, 09 Oct 2014 07:08:31 +0000
Message-ID: <4430.patch.52876e1a8fd8@nixpkgs.nixlore.dev>
In-Reply-To: <4430@nixpkgs.nixlore.dev>
References: <4430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4430/commits/52876e1a8fd836ee070bf9b6a48056cde7b8d2db
X-GitHub-Login: christopherpoole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f93f1d23fe44..ff22ef7206d5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -406,6 +406,18 @@ let
   };
 
 
+  apptools = buildPythonPackage {
+    name = "apptools";
+    version = "4.2.1";
+    src = fetchurl {
+      url = "https://github.com/enthought/apptools/archive/4.2.1.zip";
+      sha256 = "07pvynf6dclaarcjala2mxgf42lzndps6vs1hnl2pcbg6fp7wggf";
+    };
+    buildInputs = [ configobj traitsui six ];
+    propagatedBuildInputs = [ configobj traitsui six ];
+  };
+
+
   apsw = buildPythonPackage rec {
     name = "apsw-3.7.6.2-r1";
     disabled = isPyPy;
