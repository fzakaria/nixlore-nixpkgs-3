From: "Samuel W. Flint" <swflint@flintfam.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lice: make changes per pSub
Date: Sat, 16 Jun 2018 18:17:48 +0000
Message-ID: <42108.patch.78a7e249e08f@nixpkgs.nixlore.dev>
In-Reply-To: <42108@nixpkgs.nixlore.dev>
References: <42108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42108/commits/78a7e249e08fd0e2913f54dd91b17f138619e10b
X-GitHub-Login: swflint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/lice/default.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/misc/lice/default.nix b/pkgs/tools/misc/lice/default.nix
index bed1bebe60e6..bb0f93ba3283 100644
--- a/pkgs/tools/misc/lice/default.nix
+++ b/pkgs/tools/misc/lice/default.nix
@@ -2,23 +2,19 @@
 
 python3Packages.buildPythonPackage rec {
 
-  package = "lice";
   version = "0.4";
-  name = "${package}-${version}";
+  name = "lice-${version}";
 
   src = fetchFromGitHub {
     owner = "licenses";
     repo = "lice";
-    rev = "71635c2544d5edf9e93af4141467763916a86624";
-    sha256 = "059f9mnq7a5pxz2iiaih0nczq1v11m9zxr221agzv85qbwr7ii9f";
+    rev = version;
+    sha256 = "0yxf70fi8ds3hmwjply2815k466r99k8n22r0ppfhwjvp3rn60qx";
     fetchSubmodules = true;
   };
 
   meta = with stdenv.lib; {
-    description = "";
-    longDescription = ''
-
-  '';
+    description = "Print license based on selection and user options.";
     homepage = https://github.com/licenses/lice;
     license = licenses.bsd3;
     maintainers = with maintainers; [ swflint ];
