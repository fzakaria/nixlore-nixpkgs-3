From: "matthieu-db" <matthieu.de+axpo@beule.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/acme: pass environmentFile to account registration service
Date: Mon, 28 Dec 2026 15:17:10 +0000
Message-ID: <608533.patch.5946e13bef6b@nixpkgs.nixlore.dev>
In-Reply-To: <608533@nixpkgs.nixlore.dev>
References: <608533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608533/commits/5946e13bef6b9befda4e028cbb2b98fbf90cf280
X-GitHub-Login: matthieu-db
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When registering an account with an ACME CA that needs EAB, lego will run without environment variables that it needs in order to function. It then fails with: `registration: could not complete registration: server requires External Account Binding (EAB)`. Passing it to the setup service fixes that.
---
 nixos/modules/security/acme/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
index 62e6df64f2ee..d377db967643 100644
--- a/nixos/modules/security/acme/default.nix
+++ b/nixos/modules/security/acme/default.nix
@@ -78,7 +78,7 @@ let
 
   accounts = lib.concatMapAttrs (name: conf: {
     ${mkAccountHash conf.server conf} = {
-      inherit (conf) accountKeyType server email;
+      inherit (conf) accountKeyType server email environmentFile;
     };
   }) cfg.certs;
 
@@ -1338,6 +1338,8 @@ in
                 BindPaths = [
                   "${accountDirRoot}${account}:/tmp/accounts"
                 ];
+              } // lib.optionalAttrs (conf.environmentFile != null) {
+                EnvironmentFile = conf.environmentFile;
               };
               script = ''
                 ${lib.optionalString cfg.defaults.enableDebugLogs "set -x"}
