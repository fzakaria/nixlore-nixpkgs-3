From: "Rodney Lorrimar" <dev@rodney.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixos/buildkite-agent: add extraConfig option
Date: Sun, 18 Feb 2018 17:16:59 +0000
Message-ID: <35129.patch.efefba7c9b49@nixpkgs.nixlore.dev>
In-Reply-To: <35129@nixpkgs.nixlore.dev>
References: <35129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35129/commits/efefba7c9b49a36a6c71b55f45c14d28e5f9f6bf
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is useful for things like enabling debugging and increasing agent
priority, which don't warrant extra module options.
---
 .../continuous-integration/buildkite-agent.nix         | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/continuous-integration/buildkite-agent.nix b/nixos/modules/services/continuous-integration/buildkite-agent.nix
index 1b0198ac93fe..abd77ddb973e 100644
--- a/nixos/modules/services/continuous-integration/buildkite-agent.nix
+++ b/nixos/modules/services/continuous-integration/buildkite-agent.nix
@@ -65,6 +65,15 @@ in
         '';
       };
 
+      extraConfig = mkOption {
+        type = types.lines;
+        default = "";
+        example = "debug=true";
+        description = ''
+          Extra lines to be added verbatim to the configuration file.
+        '';
+      };
+
       openssh =
         { privateKeyPath = mkOption {
             type = types.path;
@@ -126,6 +135,7 @@ in
             build-path="${cfg.dataDir}/builds"
             hooks-path="${cfg.hooksPath}"
             bootstrap-script="${pkgs.buildkite-agent}/share/bootstrap.sh"
+            ${cfg.extraConfig}
             EOF
           '';
 
