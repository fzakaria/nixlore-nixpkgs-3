From: "joachim schiele" <js@lastlog.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fixed missing "types" string and added example
Date: Mon, 29 Jan 2018 14:42:27 +0000
Message-ID: <34388.patch.299d87136a4e@nixpkgs.nixlore.dev>
In-Reply-To: <34388@nixpkgs.nixlore.dev>
References: <34388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34388/commits/299d87136a4e8b31d2b89e856d5290a687e0f7bf
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/acme.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
index 191b5d977f28..f9fff09af5fa 100644
--- a/nixos/modules/security/acme.nix
+++ b/nixos/modules/security/acme.nix
@@ -10,6 +10,7 @@ let
     options = {
       webroot = mkOption {
         type = types.str;
+        example = "/var/lib/acme/acme-challenges";
         description = ''
           Where the webroot of the HTTP vhost is located.
           <filename>.well-known/acme-challenge/</filename> directory
@@ -64,7 +65,7 @@ let
         type = types.attrsOf (types.submodule {
           options = {
             action = mkOption {
-              type = enum [ "restart" "reload" ];
+              type = types.enum [ "restart" "reload" ];
               default = null;
               description = ''
                 An action to execute on systemd services after certificates are re-issues.
