From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] truvari: switch to buildPythonApplication
Date: Wed, 09 Oct 2019 19:08:54 +0000
Message-ID: <70877.patch.deb5a5e3805c@nixpkgs.nixlore.dev>
In-Reply-To: <70877@nixpkgs.nixlore.dev>
References: <70877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70877/commits/deb5a5e3805c7f9d1ed02ff69a772b4561ea19fd
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/science/biology/truvari/default.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/science/biology/truvari/default.nix b/pkgs/applications/science/biology/truvari/default.nix
index 2c90279b627c..c88ca41c1bec 100644
--- a/pkgs/applications/science/biology/truvari/default.nix
+++ b/pkgs/applications/science/biology/truvari/default.nix
@@ -1,15 +1,9 @@
 { lib
 , fetchFromGitHub
-, buildPythonPackage
-, pyvcf
-, python-Levenshtein
-, progressbar2
-, pysam
-, pyfaidx
-, intervaltree
+, python3Packages
 }:
 
-buildPythonPackage rec {
+buildPythonApplication rec {
   pname = "truvari";
   version = "1.3.2";
 
@@ -20,7 +14,7 @@ buildPythonPackage rec {
     sha256 = "0wmjz8nzibvj0ixky1m0qi7iyd204prk7glbvig1cvaab33k19f1";
   };
 
-  propagatedBuildInputs = [
+  propagatedBuildInputs = with python3Packages; [
     pyvcf
     python-Levenshtein
     progressbar2
