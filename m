From: "Arthur Noel" <arthur@0compute.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.setuptools_scm: should only ever be referenced in buildInputs
Date: Sun, 07 May 2017 17:46:03 +0000
Message-ID: <25581.patch.225859b09a7c@nixpkgs.nixlore.dev>
In-Reply-To: <25581@nixpkgs.nixlore.dev>
References: <25581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25581/commits/225859b09a7c3e7350d7b65025e1c7a2fe4a6a0d
X-GitHub-Login: kingarrrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pip-tools/default.nix | 4 ++--
 pkgs/tools/admin/simp_le/default.nix                  | 3 ++-
 pkgs/top-level/python-packages.nix                    | 6 ++++--
 3 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pip-tools/default.nix b/pkgs/development/python-modules/pip-tools/default.nix
index 5fa03a18aaa2..8151e46af80f 100644
--- a/pkgs/development/python-modules/pip-tools/default.nix
+++ b/pkgs/development/python-modules/pip-tools/default.nix
@@ -10,8 +10,8 @@ buildPythonPackage rec {
   };
 
   LC_ALL = "en_US.UTF-8";
-  buildInputs = [ pytest glibcLocales ];
-  propagatedBuildInputs = [ pip click six first setuptools_scm ];
+  buildInputs = [ pytest glibcLocales setuptools_scm ];
+  propagatedBuildInputs = [ pip click six first ];
 
   checkPhase = ''
     export HOME=$(mktemp -d)
diff --git a/pkgs/tools/admin/simp_le/default.nix b/pkgs/tools/admin/simp_le/default.nix
index 0dca16b75025..82ad2fa20485 100644
--- a/pkgs/tools/admin/simp_le/default.nix
+++ b/pkgs/tools/admin/simp_le/default.nix
@@ -14,7 +14,8 @@ pythonPackages.buildPythonApplication rec {
     $out/bin/simp_le --test
   '';
 
-  propagatedBuildInputs = with pythonPackages; [ acme setuptools_scm ];
+  buildInputs = with pythonPackages; [ setuptools_scm ];
+  propagatedBuildInputs = with pythonPackages; [ acme ];
 
   meta = with stdenv.lib; {
     homepage = "https://github.com/zenhack/simp_le";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c8aa18fce4e1..195406bd5643 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22865,7 +22865,8 @@ in {
       sha256 = "0fyniq37nnmhrk4j7mzvg6vfcpb624hb9x70g6mccyw4xrnhadv6";
     };
 
-    propagatedBuildInputs = with self; [setuptools_scm pyyaml jsonschema sphinxcontrib_httpdomain];
+    buildInputs = [ setuptools_scm ];
+    propagatedBuildInputs = with self; [pyyaml jsonschema sphinxcontrib_httpdomain];
   });
 
   sphinxcontrib_httpdomain = buildPythonPackage (rec {
@@ -25057,7 +25058,8 @@ EOF
     # Tests require `pyutil' so disable them to avoid circular references.
     doCheck = false;
 
-    propagatedBuildInputs = with self; [ six setuptools_scm pkgs.xorg.libX11 ];
+    buildInputs = [ setuptools_scm ];
+    propagatedBuildInputs = with self; [ six pkgs.xorg.libX11 ];
 
     meta = {
       description = "Fully functional X client library for Python programs";
