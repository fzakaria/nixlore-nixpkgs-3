From: "Ashley Gillman" <ashley.gillman@csiro.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] pythonPackages.prov: Add meta
Date: Tue, 16 Jan 2018 03:34:15 +0000
Message-ID: <33916.patch.d2727822a1f4@nixpkgs.nixlore.dev>
In-Reply-To: <33916@nixpkgs.nixlore.dev>
References: <33916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33916/commits/d2727822a1f4fdc185ed035c899e2b5fdb714f9c
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/prov/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/prov/default.nix b/pkgs/development/python-modules/prov/default.nix
index 4ce40f92fb86..ce9a3e7d56cd 100644
--- a/pkgs/development/python-modules/prov/default.nix
+++ b/pkgs/development/python-modules/prov/default.nix
@@ -28,4 +28,11 @@ buildPythonPackage rec {
     rdflib
   ];
   doCheck = false; # takes forever!
+
+  meta = with stdenv.lib; {
+    description = "A Python library for W3C Provenance Data Model (PROV)";
+    homepage = https://github.com/trungdong/prov;
+    license = licenses.mit;
+    maintainers = with maintainers; [ ashgillman ];
+  };
 }
