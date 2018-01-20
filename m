From: "Ashley Gillman" <ashley.gillman@csiro.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] pythonPackages.prov: More descriptive reason for skipping check phase
Date: Sat, 20 Jan 2018 11:04:52 +0000
Message-ID: <34077.patch.497e5183e540@nixpkgs.nixlore.dev>
In-Reply-To: <34077@nixpkgs.nixlore.dev>
References: <34077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34077/commits/497e5183e5405b7aa9b1f6700d1552a9f47976d9
X-GitHub-Login: FRidh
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
