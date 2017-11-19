From: "Kai Wohlfahrt" <kai.scorpio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] kerberos: move user binaries to default output
Date: Sun, 19 Nov 2017 16:26:45 +0000
Message-ID: <31832.patch.ade842f51a70@nixpkgs.nixlore.dev>
In-Reply-To: <31832@nixpkgs.nixlore.dev>
References: <31832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31832/commits/ade842f51a709e542872dce24fcbe20aa993dff7
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The intention of the previous change was to move krb5-config to .dev (it
gives the locations of headers), but it grabbed all of the user-facing
binaries too. This puts them back.
---
 nixos/tests/kerberos/mit.nix                 | 1 -
 pkgs/development/libraries/kerberos/krb5.nix | 2 +-
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/tests/kerberos/mit.nix b/nixos/tests/kerberos/mit.nix
index df13992a8360..6da3a384aa99 100644
--- a/nixos/tests/kerberos/mit.nix
+++ b/nixos/tests/kerberos/mit.nix
@@ -21,7 +21,6 @@ import ../make-test.nix ({pkgs, ...}: {
       };
     };
     users.extraUsers.alice = { isNormalUser = true; };
-    environment.systemPackages = [ pkgs.krb5Full.dev ];
   };
 
   testScript = ''
diff --git a/pkgs/development/libraries/kerberos/krb5.nix b/pkgs/development/libraries/kerberos/krb5.nix
index 165f9139ff1f..50a669b053f9 100644
--- a/pkgs/development/libraries/kerberos/krb5.nix
+++ b/pkgs/development/libraries/kerberos/krb5.nix
@@ -65,7 +65,7 @@ stdenv.mkDerivation rec {
 
   # not via outputBin, due to reference from libkrb5.so
   postInstall = ''
-    moveToOutput bin "$dev"
+    moveToOutput bin/krb5-config "$dev"
   '';
 
   enableParallelBuilding = true;
