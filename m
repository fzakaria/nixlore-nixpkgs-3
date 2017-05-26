From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] django (all versions): use dontWrapPythonPrograms flag to fix regression of #3134
Date: Fri, 26 May 2017 23:47:29 +0000
Message-ID: <26142.patch.d58817a3e774@nixpkgs.nixlore.dev>
In-Reply-To: <26142@nixpkgs.nixlore.dev>
References: <26142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26142/commits/d58817a3e7741bb7d0ffa43b346cbd32dc5a43a2
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django/1_10.nix | 1 +
 pkgs/development/python-modules/django/1_11.nix | 1 +
 pkgs/top-level/python-packages.nix              | 3 +++
 3 files changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/django/1_10.nix b/pkgs/development/python-modules/django/1_10.nix
index 6cc3af8c2700..889732b0d189 100644
--- a/pkgs/development/python-modules/django/1_10.nix
+++ b/pkgs/development/python-modules/django/1_10.nix
@@ -21,6 +21,7 @@ buildPythonPackage rec {
   ];
 
   # patch only $out/bin to avoid problems with starter templates (see #3134)
+  dontWrapPythonPrograms = true;
   postFixup = ''
     wrapPythonProgramsIn $out/bin "$out $pythonPath"
   '';
diff --git a/pkgs/development/python-modules/django/1_11.nix b/pkgs/development/python-modules/django/1_11.nix
index 01d9992220ff..c4c2151a0d2f 100644
--- a/pkgs/development/python-modules/django/1_11.nix
+++ b/pkgs/development/python-modules/django/1_11.nix
@@ -21,6 +21,7 @@ buildPythonPackage rec {
   ];
 
   # patch only $out/bin to avoid problems with starter templates (see #3134)
+  dontWrapPythonPrograms = true;
   postFixup = ''
     wrapPythonProgramsIn $out/bin "$out $pythonPath"
   '';
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a0824c36528a..04a851460561 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9971,6 +9971,7 @@ in {
     };
 
     # patch only $out/bin to avoid problems with starter templates (see #3134)
+    dontWrapPythonPrograms = true;
     postFixup = ''
       wrapPythonProgramsIn $out/bin "$out $pythonPath"
     '';
@@ -9998,6 +9999,7 @@ in {
     doCheck = false;
 
     # patch only $out/bin to avoid problems with starter templates (see #3134)
+    dontWrapPythonPrograms = true;
     postFixup = ''
       wrapPythonProgramsIn $out/bin "$out $pythonPath"
     '';
@@ -10024,6 +10026,7 @@ in {
     doCheck = false;
 
     # patch only $out/bin to avoid problems with starter templates (see #3134)
+    dontWrapPythonPrograms = true;
     postFixup = ''
       wrapPythonProgramsIn $out/bin "$out $pythonPath"
     '';
