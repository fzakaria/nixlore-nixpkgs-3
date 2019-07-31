From: "Jan Hrnko" <jan.hrnko@satoshilabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.trezor: 0.11.3 -> 0.11.4
Date: Wed, 31 Jul 2019 17:54:58 +0000
Message-ID: <65683.patch.c43f685767b3@nixpkgs.nixlore.dev>
In-Reply-To: <65683@nixpkgs.nixlore.dev>
References: <65683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65683/commits/c43f685767b3cbfce47eb9a7cc7527659c235ab4
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trezor/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/trezor/default.nix b/pkgs/development/python-modules/trezor/default.nix
index 589878d69f52..12e881536963 100644
--- a/pkgs/development/python-modules/trezor/default.nix
+++ b/pkgs/development/python-modules/trezor/default.nix
@@ -10,20 +10,21 @@
 , construct
 , libusb1
 , rlp
+, shamir-mnemonic
 }:
 
 buildPythonPackage rec {
   pname = "trezor";
-  version = "0.11.3";
+  version = "0.11.4";
 
   disabled = !isPy3k;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "c79a500e90d003073c8060d319dceb042caaba9472f13990c77ed37d04a82108";
+    sha256 = "aeb3f56a4c389495617f27bf218471b7969f636d25ddc491dfefeb8a1b3cd499";
   };
 
-  propagatedBuildInputs = [ typing-extensions protobuf hidapi ecdsa mnemonic requests pyblake2 click construct libusb1 rlp ];
+  propagatedBuildInputs = [ typing-extensions protobuf hidapi ecdsa mnemonic requests pyblake2 click construct libusb1 rlp shamir-mnemonic ];
 
   # build requires UTF-8 locale
   LANG = "en_US.UTF-8";
@@ -41,8 +42,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python library for communicating with TREZOR Bitcoin Hardware Wallet";
-    homepage = https://github.com/trezor/python-trezor;
+    homepage = "https://github.com/trezor/trezor-firmware/tree/master/python";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ np prusnak mmahut ];
+    maintainers = with lib.maintainers; [ np prusnak mmahut "1000101" ];
   };
 }
