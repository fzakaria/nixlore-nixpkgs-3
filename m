From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] ! fixup
Date: Wed, 09 Oct 2019 19:08:51 +0000
Message-ID: <70877.patch.9df032c7165d@nixpkgs.nixlore.dev>
In-Reply-To: <70877@nixpkgs.nixlore.dev>
References: <70877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70877/commits/9df032c7165dac3fdac47a46708867ea8e2bf699
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/truvari/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/science/biology/truvari/default.nix b/pkgs/applications/science/biology/truvari/default.nix
index 9bd5d137cb5e..018cc47df739 100644
--- a/pkgs/applications/science/biology/truvari/default.nix
+++ b/pkgs/applications/science/biology/truvari/default.nix
@@ -1,6 +1,5 @@
 { lib
 , fetchFromGitHub
-, python
 , pythonPackages
 , pyvcf
 , python-Levenshtein
@@ -9,8 +8,8 @@
 , pyfaidx
 , intervaltree
 }:
-pythonPackages.buildPythonPackage rec {
 
+pythonPackages.buildPythonPackage rec {
   pname = "truvari";
   version = "1.3.2";
 
@@ -32,8 +31,8 @@ pythonPackages.buildPythonPackage rec {
 
   prePatch = ''
     substituteInPlace ./setup.py \
-      --replace "pysam==0.15.2" "pysam==0.15.3" \
-      --replace "progressbar2==3.41.0" "progressbar2==3.42.0"
+      --replace '"progressbar2==3.41.0",' "" \
+      --replace '"pysam==0.15.2",' ""
   '';
 
   meta = with lib; {
@@ -47,5 +46,4 @@ pythonPackages.buildPythonPackage rec {
       is created by Spiral Genetics.
     '';
   };
-
 }
