From: "Ilya Kolpakov" <ilya.kolpakov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] require python>=3.5 for pymc3
Date: Sat, 28 Apr 2018 19:12:48 +0000
Message-ID: <39660.patch.7a8fd0358b6a@nixpkgs.nixlore.dev>
In-Reply-To: <39660@nixpkgs.nixlore.dev>
References: <39660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39660/commits/7a8fd0358b6af03f5bb93d98e894646886fb87be
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4ec2045313ed..a5edfe40b4ec 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10135,7 +10135,9 @@ in {
 
   pygraphviz = callPackage ../development/python-modules/pygraphviz { };
 
-  pymc3 = callPackage ../development/python-modules/pymc3 { };
+  pymc3 = if pythonAtLeast "3.5"
+    then callPackage ../development/python-modules/pymc3 { }
+    else null;
 
   pympler = buildPythonPackage rec {
     pname = "Pympler";
