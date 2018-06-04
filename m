From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] Fix channel names not being prefixed with "#" with old config style
Date: Mon, 04 Jun 2018 22:57:15 +0000
Message-ID: <41467.patch.6294e87698c9@nixpkgs.nixlore.dev>
In-Reply-To: <41467@nixpkgs.nixlore.dev>
References: <41467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41467/commits/6294e87698c9deaeb10c4beb21822669af042a9e
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/znc/opts.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/znc/opts.nix b/nixos/modules/services/networking/znc/opts.nix
index 83946d6409e4..e24272f9ee6b 100644
--- a/nixos/modules/services/networking/znc/opts.nix
+++ b/nixos/modules/services/networking/znc/opts.nix
@@ -243,7 +243,7 @@ in
             LoadModule = net.modules;
             Server = "${net.server} ${optionalString net.useSSL "+"}${toString net.port} ${net.password}";
             Chan = (optionalAttrs net.hasBitlbeeControlChannel { "&bitlbee" = {}; } //
-              listToAttrs (map (n: nameValuePair n {}) net.channels));
+              listToAttrs (map (n: nameValuePair "#${n}" {}) net.channels));
             extraConfig = if net.extraConf == "" then null else net.extraConf;
           }) c.networks;
           extraConfig = ([
