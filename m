From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] btchip: Disable checks because of hardware requirements
Date: Sun, 20 May 2018 13:50:16 +0000
Message-ID: <40816.patch.2ab747b111d0@nixpkgs.nixlore.dev>
In-Reply-To: <40816@nixpkgs.nixlore.dev>
References: <40816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40816/commits/2ab747b111d0623a24355686a5c99cf770d99d69
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/btchip/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/btchip/default.nix b/pkgs/development/python-modules/btchip/default.nix
index 21f0a09dc605..643630969a4d 100644
--- a/pkgs/development/python-modules/btchip/default.nix
+++ b/pkgs/development/python-modules/btchip/default.nix
@@ -12,6 +12,9 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ hidapi pyscard ecdsa ];
 
+  # tests requires hardware
+  doCheck = false;
+
   meta = with stdenv.lib; {
     description = "Python communication library for Ledger Hardware Wallet products";
     homepage = "https://github.com/LedgerHQ/btchip-python";
