From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] pythonPackages.tkinter: use this instead of the output python.tkinter
Date: Thu, 06 Oct 2016 19:11:46 +0000
Message-ID: <19309.patch.1e544b2993a6@nixpkgs.nixlore.dev>
In-Reply-To: <19309@nixpkgs.nixlore.dev>
References: <19309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19309/commits/1e544b2993a6aff0b60dd24f47258ebcccba9697
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/python.md |  2 +-
 pkgs/top-level/python-packages.nix | 17 +++++++++++++++++
 2 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/python.md b/doc/languages-frameworks/python.md
index b854641dd32e..f9a8f38af3db 100644
--- a/doc/languages-frameworks/python.md
+++ b/doc/languages-frameworks/python.md
@@ -422,7 +422,7 @@ exists.
 
 #### Missing `tkinter` module standard library
 
-To reduce closure size the `Tkinter`/`tkinter` module is available as `python.tkinter`.
+To reduce closure size the `Tkinter`/`tkinter` is put in a separate output. The `tkinter` is available as `python35Packages.tkinter`.
 
 #### Attributes on interpreters packages
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 47eb2399ec84..2fec8b50f0eb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -24655,6 +24655,23 @@ in {
     };
   };
 
+  # Tkinter/tkinter is part of the Python standard library.
+  # To reduce closure size its put in a separate output, `python.tkinter`.
+  # This alias was added to make this output work like any other Python package.
+  tkinter = mkPythonDerivation rec {
+    name = "tkinter-${python.version}";
+    src = python.tkinter;
+
+    disabled = isPy26 || isPyPy;
+
+    installPhase = ''
+      mkdir -p $out
+      cp -R ${python.tkinter}/* $out
+    '';
+
+    inherit (python) meta;
+  };
+
   tlslite = buildPythonPackage rec {
     name = "tlslite-${version}";
     version = "0.4.8";
