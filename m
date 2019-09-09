From: "Lars Jellema" <lars.jellema@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] buildkite-agents: Improve documentation
Date: Mon, 09 Sep 2019 20:31:27 +0000
Message-ID: <68378.patch.ad7169d66741@nixpkgs.nixlore.dev>
In-Reply-To: <68378@nixpkgs.nixlore.dev>
References: <68378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68378/commits/ad7169d66741014d5935d1f2269bc61489a0e06f
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../continuous-integration/buildkite-agents.nix      | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/buildkite-agents.nix b/nixos/modules/services/continuous-integration/buildkite-agents.nix
index d909eb8cb120..36a2f30e28f5 100644
--- a/nixos/modules/services/continuous-integration/buildkite-agents.nix
+++ b/nixos/modules/services/continuous-integration/buildkite-agents.nix
@@ -56,7 +56,9 @@ let
       fullName = mkOption {
         readOnly = true;
         default = fullName;
-        description = "Unit name of buildkite agent";
+        description = ''
+          Full name of the systemd service unit and of the user it runs as.
+        '';
       };
 
       runtimePackages = mkOption {
@@ -80,7 +82,7 @@ let
         type = types.str;
         default = "%hostname-${name}-%n";
         description = ''
-          The name of the agent.
+          The name of the agent as seen in the buildkite dashboard.
         '';
       };
 
@@ -213,7 +215,11 @@ in {
     type = types.attrsOf (types.submodule buildkiteOptions);
     default = {};
     description = ''
-      Attribute set of extra agents.
+      Attribute set of buildkite agents.
+
+      The attribute key is combined with the hostname and a unique integer to
+      create the final agent name. This can be overridden by setting the `name`
+      attribute.
     '';
   };
 
