From: "Drew Risinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pythonPackages.qiskit-ibmq-provider: 0.4.5 -> 0.5.0
Date: Tue, 24 Mar 2020 21:37:18 +0000
Message-ID: <83320.patch.b5aa060e9989@nixpkgs.nixlore.dev>
In-Reply-To: <83320@nixpkgs.nixlore.dev>
References: <83320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83320/commits/b5aa060e99893527aba3c0cb70a547209020c1d2
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qiskit-ibmq-provider/default.nix         | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qiskit-ibmq-provider/default.nix b/pkgs/development/python-modules/qiskit-ibmq-provider/default.nix
index a9afcff9fea8..2d6d02b5ad43 100644
--- a/pkgs/development/python-modules/qiskit-ibmq-provider/default.nix
+++ b/pkgs/development/python-modules/qiskit-ibmq-provider/default.nix
@@ -2,6 +2,7 @@
 , pythonOlder
 , buildPythonPackage
 , fetchFromGitHub
+, arrow
 , nest-asyncio
 , qiskit-terra
 , requests
@@ -15,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "qiskit-ibmq-provider";
-  version = "0.4.5";
+  version = "0.5.0";
 
   disabled = pythonOlder "3.6";
 
@@ -23,10 +24,11 @@ buildPythonPackage rec {
     owner = "Qiskit";
     repo = pname;
     rev = version;
-    sha256 = "148x3x1gk6l7nrqdllglq6ywh70k4747ybkx0bn25k3gmxd57y03";
+    sha256 = "1jhgsfspmry0qk7jkcryn4225j2azys3rm99agk6mh0jzwrvx4am";
   };
 
   propagatedBuildInputs = [
+    arrow
     nest-asyncio
     qiskit-terra
     requests
