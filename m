From: "Nathan Zadoks" <nathan@nathan7.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.setuptoolsTrial: make twisted overridable
Date: Wed, 27 Jan 2016 20:57:12 +0000
Message-ID: <12650.patch.11ad5d9421e4@nixpkgs.nixlore.dev>
In-Reply-To: <12650@nixpkgs.nixlore.dev>
References: <12650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12650/commits/11ad5d9421e4fa634257730bc52fb174aae363b4
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows matrix-synapse and tahoelafs to share this package,
despite relying on incompatible Twisted versions.
---
 pkgs/servers/matrix-synapse/default.nix | 2 +-
 pkgs/top-level/python-packages.nix      | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
index 66d9e7258f4c..6d2fc23b1e02 100644
--- a/pkgs/servers/matrix-synapse/default.nix
+++ b/pkgs/servers/matrix-synapse/default.nix
@@ -34,7 +34,7 @@ buildPythonPackage rec {
   doCheck = false;
 
   buildInputs = with pythonPackages; [
-    mock setuptoolsTrial
+    mock (setuptoolsTrial.override { twisted = twisted15; })
   ];
 
   meta = {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d6bfce3c762b..0cf8a4490061 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18164,7 +18164,7 @@ in modules // {
   };
 
 
-  setuptoolsTrial = buildPythonPackage {
+  setuptoolsTrial = makeOverridable ({ twisted ? self.twisted }: buildPythonPackage {
     name = "setuptools-trial-0.5.12";
 
     src = pkgs.fetchurl {
@@ -18181,7 +18181,7 @@ in modules // {
 
       license = "unspecified"; # !
     };
-  };
+  }) {};
 
   simplegeneric = buildPythonPackage rec {
     version = "0.8.1";
