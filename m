From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] nixos/buildkite-agents: move toString to apply attribute of sshKeyPath
Date: Mon, 09 Sep 2019 20:31:33 +0000
Message-ID: <68378.patch.1b999118d233@nixpkgs.nixlore.dev>
In-Reply-To: <68378@nixpkgs.nixlore.dev>
References: <68378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68378/commits/1b999118d233d1065205b06d0e5a2932e6de88f0
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/continuous-integration/buildkite-agents.nix  | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/buildkite-agents.nix b/nixos/modules/services/continuous-integration/buildkite-agents.nix
index 21d80395f843..50e68f430e7a 100644
--- a/nixos/modules/services/continuous-integration/buildkite-agents.nix
+++ b/nixos/modules/services/continuous-integration/buildkite-agents.nix
@@ -115,6 +115,9 @@ let
 
       sshKeyPath = mkOption {
         type = types.nullOr types.path;
+        ## NB: maximum care is taken so that secrets (ssh keys and the CI token)
+        ## don't end up in the Nix store.
+        apply = final: if final == null then null else toString final;
         default = null;
         description = ''
           Private agent SSH key.
@@ -238,18 +241,15 @@ in {
           BUILDKITE_SHELL = cfg.shell;
         };
 
-        ## NB: maximum care is taken so that secrets (ssh keys and the CI token)
-        ## don't end up in the Nix store.
         preStart = let
           sshDir = "${cfg.statePath}/.ssh";
-          sshKeyPath = toString cfg.sshKeyPath;
           tagStr = lib.concatStringsSep "," (lib.mapAttrsToList (k: v: "${k}=${v}") cfg.tags);
         in
           ''
             ${optionalString (cfg.sshKeyPath != null) ''
               mkdir -p "${sshDir}"
               chmod 700 "${sshDir}"
-              cp -f "${sshKeyPath}" "${sshDir}/id_rsa"
+              cp -f "${cfg.sshKeyPath}" "${sshDir}/id_rsa"
               chmod 600 "${sshDir}/id_rsa"
             ''}
 
