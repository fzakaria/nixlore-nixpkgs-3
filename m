From: "Ashley Gillman" <ashley.gillman@csiro.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] pythonPackages.pydotplus: Update homepage, add license and maintainers.
Date: Sat, 20 Jan 2018 11:04:49 +0000
Message-ID: <34077.patch.cb1e6fe9920f@nixpkgs.nixlore.dev>
In-Reply-To: <34077@nixpkgs.nixlore.dev>
References: <34077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34077/commits/cb1e6fe9920f32b6fb99ac7d0fc467039207af75
X-GitHub-Login: FRidh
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
