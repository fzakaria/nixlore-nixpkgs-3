From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] krb5: add deprecation date for old configuration
Date: Mon, 02 Oct 2017 03:58:49 +0000
Message-ID: <30014.patch.1406e249b302@nixpkgs.nixlore.dev>
In-Reply-To: <30014@nixpkgs.nixlore.dev>
References: <30014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30014/commits/1406e249b3028f2da017393e2ba4a53e40bc9b9e
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/krb5/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/krb5/default.nix b/nixos/modules/config/krb5/default.nix
index bdcc2d48cd1e..c22e99a0a2f1 100644
--- a/nixos/modules/config/krb5/default.nix
+++ b/nixos/modules/config/krb5/default.nix
@@ -7,7 +7,7 @@ let
   cfg = config.krb5;
 
   # This is to provide support for old configuration options (as much as is
-  # reasonable).  This can probably be removed after some time.
+  # reasonable). This can be removed after 18.03 was released.
   defaultConfig = {
     libdefaults = optionalAttrs (cfg.defaultRealm != null)
       { default_realm = cfg.defaultRealm; };
