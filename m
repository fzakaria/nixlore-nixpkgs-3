From: "Jos van Bakel" <jos@codeaddict.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gitea: fix dump
Date: Sat, 21 Sep 2019 09:26:35 +0000
Message-ID: <69201.patch.fa177937ab6e@nixpkgs.nixlore.dev>
In-Reply-To: <69201@nixpkgs.nixlore.dev>
References: <69201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69201/commits/fa177937ab6ef095f25fbac5eb144176d217f08f
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitea.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
index 6fd4183bd6b4..afc2a71ec4ac 100644
--- a/nixos/modules/services/misc/gitea.nix
+++ b/nixos/modules/services/misc/gitea.nix
@@ -289,8 +289,9 @@ in
         runConfig = "${cfg.stateDir}/custom/conf/app.ini";
         secretKey = "${cfg.stateDir}/custom/conf/secret_key";
       in ''
-        # Make sure that the stateDir exists, as well as the conf dir in there
+        # Make sure that the stateDir exists, as well as the conf and log dir in there
         mkdir -p ${cfg.stateDir}/conf
+        mkdir -p ${cfg.stateDir}/log
 
         # copy custom configuration and generate a random secret key if needed
         ${optionalString (cfg.useWizard == false) ''
