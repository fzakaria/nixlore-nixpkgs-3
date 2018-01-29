From: "joachim schiele" <js@lastlog.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] tiny fix
Date: Mon, 29 Jan 2018 14:42:29 +0000
Message-ID: <34388.patch.2e6775ea6e72@nixpkgs.nixlore.dev>
In-Reply-To: <34388@nixpkgs.nixlore.dev>
References: <34388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34388/commits/2e6775ea6e72c5b026365adf851e297e742f67e6
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/acme.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
index 8f821de7e5b9..aacdcbdd53d6 100644
--- a/nixos/modules/security/acme.nix
+++ b/nixos/modules/security/acme.nix
@@ -165,7 +165,6 @@ in
       certs = mkOption {
         default = { };
         type = with types; attrsOf (submodule certOpts);
-
         description = ''
           Attribute set of certificates to get signed and renewed.
         '';
