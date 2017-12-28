From: "Kosyrev Serge" <serge.kosyrev@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] buildkite: address review suggestions
Date: Thu, 28 Dec 2017 12:09:38 +0000
Message-ID: <33133.patch.da9bf94b9410@nixpkgs.nixlore.dev>
In-Reply-To: <33133@nixpkgs.nixlore.dev>
References: <33133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33133/commits/da9bf94b94109d4c2fcc7addab2e5dca72976549
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/continuous-integration/buildkite-agent.nix      | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/buildkite-agent.nix b/nixos/modules/services/continuous-integration/buildkite-agent.nix
index 41a1cc9d6420..62ab1157d098 100644
--- a/nixos/modules/services/continuous-integration/buildkite-agent.nix
+++ b/nixos/modules/services/continuous-integration/buildkite-agent.nix
@@ -48,9 +48,10 @@ in
         '';
       };
 
-      hooks-path = mkOption {
+      hooksPath = mkOption {
         type = types.str;
         default = "${pkgs.buildkite-agent}/share/hooks";
+        defaultText = "${pkgs.buildkite-agent}/share/hooks";
         description = ''
           Path to the directory storing the hooks.
         '';
@@ -126,8 +127,6 @@ in
             hooks-path="${cfg.hooks-path}"
             bootstrap-script="${pkgs.buildkite-agent}/share/bootstrap.sh"
             EOF
-
-            chmod +x ${cfg.hooks-path}/* 2>/dev/null || true # Guard against read-only paths.
           '';
 
         serviceConfig =
