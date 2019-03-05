From: "Sam Hug" <s@m-h.ug>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.ppft: use custom checkPhase
Date: Tue, 05 Mar 2019 20:20:57 +0000
Message-ID: <56910.patch.529bffccd86e@nixpkgs.nixlore.dev>
In-Reply-To: <56910@nixpkgs.nixlore.dev>
References: <56910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56910/commits/529bffccd86e03836bbb8af69d40551a1b5dc357
X-GitHub-Login: samhug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ppft/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/ppft/default.nix b/pkgs/development/python-modules/ppft/default.nix
index 0cac4cb1b1ee..770b3a5a73e0 100644
--- a/pkgs/development/python-modules/ppft/default.nix
+++ b/pkgs/development/python-modules/ppft/default.nix
@@ -13,6 +13,10 @@ buildPythonPackage rec {
     sha256 = "5537b00afb7b247da0f59cc57ee5680178be61c8b2e21b5a0672b70a3d247791";
   };
 
+  checkPhase = ''
+    python -m ppft.tests
+  '';
+
   propagatedBuildInputs = [ six ];
 
   meta = with stdenv.lib; {
