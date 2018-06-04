From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] Remove unnecessary (and confusing) parens
Date: Mon, 04 Jun 2018 22:57:16 +0000
Message-ID: <41467.patch.c09bdea84b7e@nixpkgs.nixlore.dev>
In-Reply-To: <41467@nixpkgs.nixlore.dev>
References: <41467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41467/commits/c09bdea84b7e8ad603cd0487c4af91a5a774e369
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/znc/opts.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/znc/opts.nix b/nixos/modules/services/networking/znc/opts.nix
index e24272f9ee6b..76a0d6320535 100644
--- a/nixos/modules/services/networking/znc/opts.nix
+++ b/nixos/modules/services/networking/znc/opts.nix
@@ -242,8 +242,8 @@ in
           Network = mapAttrs (name: net: {
             LoadModule = net.modules;
             Server = "${net.server} ${optionalString net.useSSL "+"}${toString net.port} ${net.password}";
-            Chan = (optionalAttrs net.hasBitlbeeControlChannel { "&bitlbee" = {}; } //
-              listToAttrs (map (n: nameValuePair "#${n}" {}) net.channels));
+            Chan = optionalAttrs net.hasBitlbeeControlChannel { "&bitlbee" = {}; } //
+              listToAttrs (map (n: nameValuePair "#${n}" {}) net.channels);
             extraConfig = if net.extraConf == "" then null else net.extraConf;
           }) c.networks;
           extraConfig = ([
