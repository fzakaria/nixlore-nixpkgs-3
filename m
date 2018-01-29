From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] Disable check
Date: Mon, 29 Jan 2018 10:56:38 +0000
Message-ID: <34379.patch.b1aeda330f46@nixpkgs.nixlore.dev>
In-Reply-To: <34379@nixpkgs.nixlore.dev>
References: <34379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34379/commits/b1aeda330f469a0e02f72b6802513884118e1dba
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/profiling/pyprof2calltree/default.nix      | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/profiling/pyprof2calltree/default.nix b/pkgs/development/tools/profiling/pyprof2calltree/default.nix
index 8f47eb71911e..a07339d5486d 100644
--- a/pkgs/development/tools/profiling/pyprof2calltree/default.nix
+++ b/pkgs/development/tools/profiling/pyprof2calltree/default.nix
@@ -9,11 +9,13 @@ buildPythonApplication rec {
     sha256 = "38a0774f7716d5303d4c57ff89ec24258154942666e4404558f6ac10f8bb1e52";
   };
 
-  checkInputs = [ setuptools ];
-  checkPhase = ''
-    ${python.interpreter} -m unittest discover -s test
-  '';
-#  doCheck = false;
+  # Check disabled because of upstream packaging bug
+  # https://github.com/NixOS/nixpkgs/pull/34379#discussion_r164498796
+  # checkInputs = [ setuptools ];
+  # checkPhase = ''
+  #   ${python.interpreter} -m unittest discover -s test
+  # '';
+  doCheck = false;
 
   meta = with lib; {
     description = "Help visualize profiling data from cProfile with kcachegrind and qcachegrind";
