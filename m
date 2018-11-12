From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nextcloud: improve doc around hostName
Date: Mon, 12 Nov 2018 05:53:33 +0000
Message-ID: <50256.patch.bc11a5dc2431@nixpkgs.nixlore.dev>
In-Reply-To: <50256@nixpkgs.nixlore.dev>
References: <50256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50256/commits/bc11a5dc24317df37d55b779d49145a82303743a
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix spelling hostName vs hostname.
Mention nextcloud blocking if hostName wrongly set.
---
 nixos/modules/services/web-apps/nextcloud.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index f3590773376e..1655992bcb1f 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -38,7 +38,10 @@ in {
     enable = mkEnableOption "nextcloud";
     hostName = mkOption {
       type = types.str;
-      description = "FQDN for the nextcloud instance.";
+      description = ''
+        FQDN for the nextcloud instance. Automatically added to
+        <literal>extraTrustedDomains</literal> are accepted.
+      '';
     };
     home = mkOption {
       type = types.str;
@@ -216,8 +219,8 @@ in {
         default = [];
         description = ''
           Trusted domains, from which the nextcloud installation will be
-          acessible.  You don't need to add
-          <literal>services.nextcloud.hostname</literal> here.
+          acessible.  You don't need to add either localhost or
+          <literal>services.nextcloud.hostName</literal> here.
         '';
       };
     };
