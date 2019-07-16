From: "Kier Davis" <kierdavis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] pius: switch to Python 3
Date: Tue, 16 Jul 2019 06:48:07 +0000
Message-ID: <64870.patch.680ee0a45ae7@nixpkgs.nixlore.dev>
In-Reply-To: <64870@nixpkgs.nixlore.dev>
References: <64870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64870/commits/680ee0a45ae747a0a1f85b7d886e3eb8055c44f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pius 3.0.0 requires Python 3.
---
 pkgs/tools/security/pius/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/pius/default.nix b/pkgs/tools/security/pius/default.nix
index f82f705fc8ee..fed63390d284 100644
--- a/pkgs/tools/security/pius/default.nix
+++ b/pkgs/tools/security/pius/default.nix
@@ -1,7 +1,7 @@
-{ fetchFromGitHub, stdenv, pythonPackages, gnupg, perl }:
+{ fetchFromGitHub, stdenv, python3Packages, gnupg, perl }:
 
 let version = "3.0.0"; in
-pythonPackages.buildPythonApplication {
+python3Packages.buildPythonApplication {
   name = "pius-${version}";
   namePrefix = "";
 
@@ -19,7 +19,7 @@ pythonPackages.buildPythonApplication {
   '';
 
   nativeBuildInputs = [ perl ];
-  propagatedBuildInputs = with pythonPackages; [ six ];
+  propagatedBuildInputs = with python3Packages; [ six ];
 
   meta = {
     homepage = https://www.phildev.net/pius/;
