From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] btchip: Python modules as propagatedBuildInputs
Date: Sun, 20 May 2018 13:50:15 +0000
Message-ID: <40816.patch.f00dc149ce19@nixpkgs.nixlore.dev>
In-Reply-To: <40816@nixpkgs.nixlore.dev>
References: <40816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40816/commits/f00dc149ce19f0b7a15e994ef5c555f3bbf58e28
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/btchip/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/btchip/default.nix b/pkgs/development/python-modules/btchip/default.nix
index 72cc3ae389ec..21f0a09dc605 100644
--- a/pkgs/development/python-modules/btchip/default.nix
+++ b/pkgs/development/python-modules/btchip/default.nix
@@ -10,7 +10,7 @@ buildPythonPackage rec {
     sha256 = "16g9l3rpxpvvkdx08mgy0ligvsfcpzdrh4hplj104cpprrbsqd6v";
   };
 
-  buildInputs = [ hidapi pyscard ecdsa ];
+  propagatedBuildInputs = [ hidapi pyscard ecdsa ];
 
   meta = with stdenv.lib; {
     description = "Python communication library for Ledger Hardware Wallet products";
