From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/25] python3Packages.rdkit: add pkgs.boost
Date: Fri, 11 Dec 2026 15:23:26 +0000
Message-ID: <600851.patch.5510a884a68e@nixpkgs.nixlore.dev>
In-Reply-To: <600851@nixpkgs.nixlore.dev>
References: <600851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600851/commits/5510a884a68ed943a5fe4d1e4d5aea3e6e2f4148
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211152326.8k0zt2YaCnY33jNsBT80A_wv-_EpLjQju5hAppD-LRM@z>

---
 pkgs/development/python-modules/rdkit/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/rdkit/default.nix b/pkgs/development/python-modules/rdkit/default.nix
index 414b63f258f8..3529b5713383 100644
--- a/pkgs/development/python-modules/rdkit/default.nix
+++ b/pkgs/development/python-modules/rdkit/default.nix
@@ -17,6 +17,7 @@
   numpy,
   pandas,
   pillow,
+  pkgs,
 }:
 let
   external = {
@@ -138,6 +139,7 @@ buildPythonPackage rec {
     coordgenlibs
     eigen
     maeparser
+    pkgs.boost
   ];
 
   dependencies = [
