From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/traefik: also mention docker group
Date: Thu, 08 Feb 2018 20:28:30 +0000
Message-ID: <34749.patch.5442607db11e@nixpkgs.nixlore.dev>
In-Reply-To: <34749@nixpkgs.nixlore.dev>
References: <34749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34749/commits/5442607db11ec1e38344cbd05dfa4428c24e873a
X-GitHub-Login: moredhel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/traefik.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
index 4174990f6cd0..b6c7fef21fb2 100644
--- a/nixos/modules/services/web-servers/traefik.nix
+++ b/nixos/modules/services/web-servers/traefik.nix
@@ -67,7 +67,11 @@ in {
     group = mkOption {
       default = "traefik";
       type = types.string;
-      description = "set the group that traefik runs under";
+      example = "docker";
+      description = ''
+        Set the group that traefik runs under.
+        For the docker backend this needs to be set to <literal>docker</literal> instead.
+      '';
     };
 
     package = mkOption {
