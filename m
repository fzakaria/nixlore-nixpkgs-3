From: "Rodney Lorrimar" <dev@rodney.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] gogs service: fix encoding of secret key
Date: Sat, 22 Apr 2017 16:16:32 +0000
Message-ID: <25116.patch.0c9512d26314@nixpkgs.nixlore.dev>
In-Reply-To: <25116@nixpkgs.nixlore.dev>
References: <25116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25116/commits/0c9512d263145800206db5aa49a53bd42a9b8a27
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was getting a secret key like this:

  [security]
  SECRET_KEY = 7X

Use coreutils base64 instead to get the full 256 bits of randomness.
---
 nixos/modules/services/misc/gogs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/gogs.nix b/nixos/modules/services/misc/gogs.nix
index ca8fc06e4835..ec3aff0678d3 100644
--- a/nixos/modules/services/misc/gogs.nix
+++ b/nixos/modules/services/misc/gogs.nix
@@ -169,7 +169,7 @@ in
         ${optionalString (cfg.useWizard == false) ''
           mkdir -p ${cfg.stateDir}/custom/conf
           cp -f ${configFile} ${cfg.stateDir}/custom/conf/app.ini
-          KEY=$(head -c 16 /dev/urandom | tr -dc A-Za-z0-9)
+          KEY=$(head -c 16 /dev/urandom | base64)
           sed -i "s,#secretkey#,$KEY,g" ${cfg.stateDir}/custom/conf/app.ini
         ''}
 
