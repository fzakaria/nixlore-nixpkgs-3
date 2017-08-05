From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] strongswan-swanctl: fixed type of 'file' options
Date: Sat, 05 Aug 2017 13:07:24 +0000
Message-ID: <27958.patch.85abad9e1c70@nixpkgs.nixlore.dev>
In-Reply-To: <27958@nixpkgs.nixlore.dev>
References: <27958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27958/commits/85abad9e1c70f113faaeba1a95753070233dc06d
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/strongswan-swanctl/swanctl-params.nix   | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/strongswan-swanctl/swanctl-params.nix b/nixos/modules/services/networking/strongswan-swanctl/swanctl-params.nix
index 939f58e2bab9..ad211f41eef0 100644
--- a/nixos/modules/services/networking/strongswan-swanctl/swanctl-params.nix
+++ b/nixos/modules/services/networking/strongswan-swanctl/swanctl-params.nix
@@ -1058,7 +1058,7 @@ in {
     '';
 
     private = mkPrefixedAttrsOfParams {
-      file = mkPrefixedAttrsOfParam (mkOptionalStrParam "") ''
+      file = mkOptionalStrParam ''
         File name in the private folder for which this passphrase should be used.
       '';
 
@@ -1071,7 +1071,7 @@ in {
     '';
 
     rsa = mkPrefixedAttrsOfParams {
-      file = mkPrefixedAttrsOfParam (mkOptionalStrParam "") ''
+      file = mkOptionalStrParam ''
         File name in the <literal>rsa</literal> folder for which this passphrase
         should be used.
       '';
@@ -1084,7 +1084,7 @@ in {
     '';
 
     ecdsa = mkPrefixedAttrsOfParams {
-      file = mkPrefixedAttrsOfParam (mkOptionalStrParam "") ''
+      file = mkOptionalStrParam ''
         File name in the <literal>ecdsa</literal> folder for which this
         passphrase should be used.
       '';
@@ -1097,7 +1097,7 @@ in {
     '';
 
     pkcs8 = mkPrefixedAttrsOfParams {
-      file = mkPrefixedAttrsOfParam (mkOptionalStrParam "") ''
+      file = mkOptionalStrParam ''
         File name in the <literal>pkcs8</literal> folder for which this
         passphrase should be used.
       '';
@@ -1110,7 +1110,7 @@ in {
     '';
 
     pkcs12 = mkPrefixedAttrsOfParams {
-      file = mkPrefixedAttrsOfParam (mkOptionalStrParam "") ''
+      file = mkOptionalStrParam ''
         File name in the <literal>pkcs12</literal> folder for which this
         passphrase should be used.
       '';
