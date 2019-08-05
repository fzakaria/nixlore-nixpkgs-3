From: "Alex Whitt" <alex.joseph.whitt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/jenkins: Copy plugins as .jpi to fix initialization errors
Date: Mon, 05 Aug 2019 21:38:32 +0000
Message-ID: <66124.patch.34f63e4edcac@nixpkgs.nixlore.dev>
In-Reply-To: <66124@nixpkgs.nixlore.dev>
References: <66124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66124/commits/34f63e4edcac34538820308852574f4b1d854773
X-GitHub-Login: WhittlesJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/continuous-integration/jenkins/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/jenkins/default.nix b/nixos/modules/services/continuous-integration/jenkins/default.nix
index ec6a36413fe7..0ec906713885 100644
--- a/nixos/modules/services/continuous-integration/jenkins/default.nix
+++ b/nixos/modules/services/continuous-integration/jenkins/default.nix
@@ -193,7 +193,7 @@ in {
               then ""
               else
                 let pluginCmds = lib.attrsets.mapAttrsToList
-                      (n: v: "cp ${v} ${cfg.home}/plugins/${n}.hpi")
+                      (n: v: "cp ${v} ${cfg.home}/plugins/${n}.jpi")
                       cfg.plugins;
                 in ''
                   rm -r ${cfg.home}/plugins || true
