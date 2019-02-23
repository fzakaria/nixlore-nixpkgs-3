From: "David Gazdos" <david@gazdos.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trezor: adding glibcLocales to build inputs
Date: Sat, 23 Feb 2019 21:57:35 +0000
Message-ID: <56262.patch.f96605483de8@nixpkgs.nixlore.dev>
In-Reply-To: <56262@nixpkgs.nixlore.dev>
References: <56262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56262/commits/f96605483de8ef22c3c9e76adede08a38771bbb9
X-GitHub-Login: Dlahacz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trezor/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/trezor/default.nix b/pkgs/development/python-modules/trezor/default.nix
index 7808eb359326..31dfd13e72a4 100644
--- a/pkgs/development/python-modules/trezor/default.nix
+++ b/pkgs/development/python-modules/trezor/default.nix
@@ -10,6 +10,7 @@
 , construct
 , libusb1
 , rlp
+, glibcLocales
 }:
 
 buildPythonPackage rec {
@@ -23,7 +24,7 @@ buildPythonPackage rec {
     sha256 = "6043f321d856e1b45b9df0c37810264f08d065bb56cd999f61a05fe2906e9e18";
   };
 
-  propagatedBuildInputs = [ typing-extensions protobuf hidapi ecdsa mnemonic requests pyblake2 click construct libusb1 rlp ];
+  propagatedBuildInputs = [ typing-extensions protobuf hidapi ecdsa mnemonic requests pyblake2 click construct libusb1 rlp glibcLocales ];
 
   # build requires UTF-8 locale
   LANG = "en_US.UTF-8";
