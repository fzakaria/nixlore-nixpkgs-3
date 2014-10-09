From: "Christopher Poole" <mail@christopherpoole.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] Added the pyface Python packge.
Date: Thu, 09 Oct 2014 07:08:29 +0000
Message-ID: <4430.patch.079daf96e426@nixpkgs.nixlore.dev>
In-Reply-To: <4430@nixpkgs.nixlore.dev>
References: <4430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4430/commits/079daf96e42654f659c532bd92698fa2ef017d6c
X-GitHub-Login: christopherpoole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 74dee2c50442..d38e62e0fe2f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6912,6 +6912,19 @@ let
     };
   };
 
+
+  pyface = buildPythonPackage {
+    name = "pyface";
+    version = "4.4.0";
+    src = fetchurl {
+      url = "https://pypi.python.org/packages/source/p/pyface/pyface-4.4.0.tar.gz";
+      md5 = "0e8667a365042310b7302d968e067e5b";
+    };
+    buildInputs = [ traits ];
+    propagatedBuildInputs = [ traits ];
+  };
+
+
   pyfeed = buildPythonPackage rec {
     url = "http://www.blarg.net/%7Esteveha/pyfeed-0.7.4.tar.gz";
     name = stdenv.lib.nameFromURL url ".tar";
