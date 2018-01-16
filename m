From: "Ashley Gillman" <ashley.gillman@csiro.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] pythonPackages.pydotplus: Update homepage, add license and maintainers.
Date: Tue, 16 Jan 2018 03:34:16 +0000
Message-ID: <33916.patch.4b0d9b308b94@nixpkgs.nixlore.dev>
In-Reply-To: <33916@nixpkgs.nixlore.dev>
References: <33916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33916/commits/4b0d9b308b94ea8d79edfc067a8b4b34db2485b3
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydotplus/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydotplus/default.nix b/pkgs/development/python-modules/pydotplus/default.nix
index db924e489985..0640374fa656 100644
--- a/pkgs/development/python-modules/pydotplus/default.nix
+++ b/pkgs/development/python-modules/pydotplus/default.nix
@@ -20,8 +20,10 @@ buildPythonPackage rec {
     graphviz
   ];
 
-  meta = {
-    homepage = https://code.google.com/p/pydot/;
+  meta = with stdenv.lib; {
+    homepage = https://github.com/erocarrera/pydot;
     description = "An improved version of the old pydot project that provides a Python Interface to Graphviz’s Dot language";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ashgillman ];
   };
 }
