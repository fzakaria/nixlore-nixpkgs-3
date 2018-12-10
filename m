From: "ivanbrennan" <ivan.brennan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] credstash: document the removal of bin/credstash.py
Date: Mon, 10 Dec 2018 00:42:45 +0000
Message-ID: <51807.patch.b85f82ccdc96@nixpkgs.nixlore.dev>
In-Reply-To: <51807@nixpkgs.nixlore.dev>
References: <51807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51807/commits/b85f82ccdc96296edc762f1823e355bb47341509
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make it clear why we're removing this file. For a more in-depth
description of the issue it addresses, see the previous commit:
2fc870e1884debf77d1325deb98ca0c020418623
---
 pkgs/development/python-modules/credstash/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/credstash/default.nix b/pkgs/development/python-modules/credstash/default.nix
index aa9b7b7929b9..e761792bb999 100644
--- a/pkgs/development/python-modules/credstash/default.nix
+++ b/pkgs/development/python-modules/credstash/default.nix
@@ -9,6 +9,12 @@ buildPythonPackage rec {
     sha256 = "814560f99ae2409e2c6d906d878f9dadada5d1d0a950aafb6b2c0d535291bdfb";
   };
 
+  # The install phase puts an executable and a copy of the library it imports in
+  # bin/credstash and bin/credstash.py, despite the fact that the library is also
+  # installed to lib/python<version>/site-packages/credstash.py.
+  # If we apply wrapPythonPrograms to bin/credstash.py then the executable will try
+  # to import the credstash module from the resulting shell script. Removing this
+  # file ensures that Python imports the module from site-packages library.
   postInstall = "rm $out/bin/credstash.py";
 
   nativeBuildInputs = [ nose ];
