From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] krb5 module: use mkEnableOption
Date: Mon, 12 Sep 2016 05:53:01 +0000
Message-ID: <18526.patch.707e0099a16b@nixpkgs.nixlore.dev>
In-Reply-To: <18526@nixpkgs.nixlore.dev>
References: <18526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18526/commits/707e0099a16b57bbb1472a81004ddbde987e8950
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/krb5.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/config/krb5.nix b/nixos/modules/config/krb5.nix
index d318b7207429..6510ed386121 100644
--- a/nixos/modules/config/krb5.nix
+++ b/nixos/modules/config/krb5.nix
@@ -15,10 +15,7 @@ in
 
     krb5 = {
 
-      enable = mkOption {
-        default = false;
-        description = "Whether to enable Kerberos V.";
-      };
+      enable = mkEnableOption "Kerberos V";
 
       defaultRealm = mkOption {
         default = "ATENA.MIT.EDU";
