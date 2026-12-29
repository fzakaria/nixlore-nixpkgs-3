From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/21] nixos/bitwarden-directory-connector-cli: fix outdated config layout
Date: Tue, 29 Dec 2026 09:56:29 +0000
Message-ID: <608865.patch.03fe13354c15@nixpkgs.nixlore.dev>
In-Reply-To: <608865@nixpkgs.nixlore.dev>
References: <608865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608865/commits/03fe13354c15d6916260f3ef2a1d4bc805e638d3
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229095629.aSFq61trBO2tN3dXLCmKRMsYS4liH-HpiXGFVlB48iM@z>

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../security/bitwarden-directory-connector-cli.nix         | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/security/bitwarden-directory-connector-cli.nix b/nixos/modules/services/security/bitwarden-directory-connector-cli.nix
index 57decbcb521d..f562c636392f 100644
--- a/nixos/modules/services/security/bitwarden-directory-connector-cli.nix
+++ b/nixos/modules/services/security/bitwarden-directory-connector-cli.nix
@@ -308,10 +308,9 @@ in
           export BW_CLIENTSECRET="$(< ${escapeShellArg cfg.secrets.bitwarden.client_path_secret})"
           ${lib.getExe cfg.package} login
 
-          jq '.authenticatedAccounts[0] as $account
-            | .[$account].directoryConfigurations.ldap |= $ldap_data
-            | .[$account].directorySettings.organizationId |= $orgID
-            | .[$account].directorySettings.sync |= $sync_data' \
+          jq '.directoryLdap |= $ldap_data
+            | .organizationId |= $orgID
+            | .sync |= $sync_data' \
             --argjson ldap_data ${escapeShellArg cfg.ldap.finalJSON} \
             --arg orgID "''${BW_CLIENTID//organization.}" \
             --argjson sync_data ${escapeShellArg cfg.sync.finalJSON} \
