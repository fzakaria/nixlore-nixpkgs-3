From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] fixup! pythonPackages.uritemplate: 0.6 -> 3.0.0
Date: Thu, 05 Apr 2018 10:24:21 +0000
Message-ID: <38456.patch.cd042ab504fb@nixpkgs.nixlore.dev>
In-Reply-To: <38456@nixpkgs.nixlore.dev>
References: <38456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38456/commits/cd042ab504fb88b28de99e3097bd9ec034efd967
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/fava/default.nix | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/office/fava/default.nix b/pkgs/applications/office/fava/default.nix
index 047211110574..265aba969ba6 100644
--- a/pkgs/applications/office/fava/default.nix
+++ b/pkgs/applications/office/fava/default.nix
@@ -1,27 +1,38 @@
 { stdenv, python3, beancount }:
 
 let
-  inherit (python3.pkgs) buildPythonApplication fetchPypi;
+  python = python3.override {
+    packageOverrides = self: super: {
+      uritemplate = super.uritemplate.overridePythonAttrs (oldAttrs: rec {
+        version = "0.6";
+        src = oldAttrs.src.override {
+          inherit version;
+          sha256 = "1zapwg406vkwsirnzc6mwq9fac4az8brm6d9bp5xpgkyxc5263m3";
+        };
+      });
+    };
+  };
 in
-buildPythonApplication rec {
+
+python.pkgs.buildPythonApplication rec {
   pname = "fava";
   version = "1.7";
 
-  src = fetchPypi {
+  src = python.pkgs.fetchPypi {
     inherit pname version;
     sha256 = "0bxnh977r821b8vy36z81k40pazbxspx4wa9sp4ppanx7cha9sy4";
   };
 
   doCheck = false;
 
-  propagatedBuildInputs = with python3.pkgs;
+  propagatedBuildInputs = with python.pkgs;
     [ flask dateutil pygments wheel markdown2 flaskbabel tornado
       click beancount uritemplate httplib2 Babel ];
 
   meta = {
-    homepage = https://beancount.github.io/fava;
+    homepage    = https://beancount.github.io/fava;
     description = "Web interface for beancount";
-    license = stdenv.lib.licenses.mit;
+    license     = stdenv.lib.licenses.mit;
     maintainers = with stdenv.lib.maintainers; [ matthiasbeyer ];
   };
 }
