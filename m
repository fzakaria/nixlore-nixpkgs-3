From: "Ashley Gillman" <ashley.gillman@csiro.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] pythonPackages.prov: More descriptive reason for skipping check phase
Date: Tue, 16 Jan 2018 03:34:21 +0000
Message-ID: <33916.patch.4f6283d93251@nixpkgs.nixlore.dev>
In-Reply-To: <33916@nixpkgs.nixlore.dev>
References: <33916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33916/commits/4f6283d9325169ee741f7187667a64ff95eb4feb
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/prov/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/prov/default.nix b/pkgs/development/python-modules/prov/default.nix
index f80a3a1babfe..bf4b38aa146b 100644
--- a/pkgs/development/python-modules/prov/default.nix
+++ b/pkgs/development/python-modules/prov/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     pydotplus
     rdflib
   ];
-  doCheck = false; # takes forever!
+  doCheck = false; # takes ~60 mins
 
   meta = with stdenv.lib; {
     description = "A Python library for W3C Provenance Data Model (PROV)";
