From: "Ashley Gillman" <ashley.gillman@csiro.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] pythonPackages.nipype: Document reason for buildInputs.
Date: Tue, 16 Jan 2018 03:34:23 +0000
Message-ID: <33916.patch.04c960c2e424@nixpkgs.nixlore.dev>
In-Reply-To: <33916@nixpkgs.nixlore.dev>
References: <33916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33916/commits/04c960c2e424d5d0050d24ce0bef231670aeab98
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nipype/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nipype/default.nix b/pkgs/development/python-modules/nipype/default.nix
index 42566d99944b..8ee6eeb104b4 100644
--- a/pkgs/development/python-modules/nipype/default.nix
+++ b/pkgs/development/python-modules/nipype/default.nix
@@ -36,9 +36,9 @@ buildPythonPackage rec {
     sha256 = "0airdrh93vwmbfkqxp5cqfzm0zzqcvjnvphv3zhg197y39xxpl1k";
   };
 
-  doCheck = false; # fails with TypeError: None is not callable
+  doCheck = false;  # fails with TypeError: None is not callable
   checkInputs = [ which ];
-  buildInputs = [ pytest mock ];
+  buildInputs = [ pytest mock ];  # required in installPhase
   propagatedBuildInputs = [
     click
     dateutil
