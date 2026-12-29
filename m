From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/22] nixos/bitwarden-directory-connector-cli: fix removeDisabled description
Date: Tue, 29 Dec 2026 09:56:47 +0000
Message-ID: <608865.patch.1e32d60b9c95@nixpkgs.nixlore.dev>
In-Reply-To: <608865@nixpkgs.nixlore.dev>
References: <608865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608865/commits/1e32d60b9c95f4f6c11a8696f86f1dbc5f26d6bb
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229095647.VMYFK5QRVpi-rR6-EQIyTfub_CXc2hjoUuWKv8Fg8-M@z>

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../services/security/bitwarden-directory-connector-cli.nix     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/bitwarden-directory-connector-cli.nix b/nixos/modules/services/security/bitwarden-directory-connector-cli.nix
index 63ce7dab2fd2..01ae7750ba0d 100644
--- a/nixos/modules/services/security/bitwarden-directory-connector-cli.nix
+++ b/nixos/modules/services/security/bitwarden-directory-connector-cli.nix
@@ -220,7 +220,7 @@ in
                     removeDisabled = mkOption {
                       type = types.bool;
                       default = true;
-                      description = "Remove users from Bitwarden groups if no longer in the LDAP group.";
+                      description = "Remove users whose accounts are disabled in the directory.";
                     };
 
                     overwriteExisting = mkOption {
