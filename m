From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Setting the default to true, and fixing the description
Date: Thu, 02 Nov 2017 08:51:33 +0000
Message-ID: <31122.patch.dcdeda06f2c4@nixpkgs.nixlore.dev>
In-Reply-To: <31122@nixpkgs.nixlore.dev>
References: <31122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31122/commits/dcdeda06f2c404530b33140dc11ed449cdd7799d
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/acme.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
index 6e67f63ff424..f89aa04bf00d 100644
--- a/nixos/modules/security/acme.nix
+++ b/nixos/modules/security/acme.nix
@@ -141,16 +141,15 @@ in
 
       production = mkOption {
         type = types.bool;
-        default = false;
+        default = true;
         description = ''
           If set to true, use Let's Encrypt's production environment
           instead of the staging environment. The main benefit of the
           staging environment is to get much higher rate limits.
 
-          See https://letsencrypt.org/docs/staging-environment for
-          more detail.
-        '';
-      };
+          See
+          <literal>https://letsencrypt.org/docs/staging-environment</literal>
+          for more detail.  ''; };
 
       certs = mkOption {
         default = { };
