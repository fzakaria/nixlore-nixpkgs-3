From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] [WIP] nixos/bulwark: use path type for file options
Date: Fri, 16 Oct 2026 17:47:25 +0000
Message-ID: <574920.patch.fd241b2429c0@nixpkgs.nixlore.dev>
In-Reply-To: <574920@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920/commits/fd241b2429c0f7b09db4d146d57d4cbfb26aa43f
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/bulwark.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/bulwark.nix b/nixos/modules/services/web-apps/bulwark.nix
index 6f4ef35b39d0..6334c007f981 100644
--- a/nixos/modules/services/web-apps/bulwark.nix
+++ b/nixos/modules/services/web-apps/bulwark.nix
@@ -34,11 +34,13 @@ let
   inherit (lib.types)
     attrsOf
     bool
+    coercedTo
     enum
     int
     listOf
     nullOr
     package
+    path
     port
     str
     submodule
@@ -278,7 +280,8 @@ in
                   description = "OAuth client ID registered with your identity provider.";
                 };
                 clientSecretFile = mkOption {
-                  type = nullOr str;
+                  type = nullOr (coercedTo path toString str);
+                  apply = toString;
                   description = "Path to a file containing the OAuth client secret (server-side only, never exposed to the browser).";
                 };
                 issuerUrl = mkOption {
@@ -326,7 +329,8 @@ in
           };
 
           sessionSecretFile = mkOption {
-            type = nullOr str;
+            type = nullOr (coercedTo path toString str);
+            apply = toString;
             description = ''
               Path to a file containing the secret key for encrypting "Remember me" sessions and settings sync data.
               Required for both "Remember me" and settings sync features.
@@ -448,7 +452,8 @@ in
 
         options = {
           passwordHashFile = mkOption {
-            type = str;
+            type = coercedTo path toString str;
+            apply = toString;
             description = ''
               File containing the admin password hash
 
