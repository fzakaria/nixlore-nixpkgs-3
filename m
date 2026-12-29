From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/23] nixos/bitwarden-directory-connector-cli: reject conflicting sync options
Date: Tue, 29 Dec 2026 09:56:48 +0000
Message-ID: <608865.patch.7664148690df@nixpkgs.nixlore.dev>
In-Reply-To: <608865@nixpkgs.nixlore.dev>
References: <608865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608865/commits/7664148690dfee4c579cd9fcbed1597993a986fa
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../services/security/bitwarden-directory-connector-cli.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/bitwarden-directory-connector-cli.nix b/nixos/modules/services/security/bitwarden-directory-connector-cli.nix
index 04453d874206..b66fe467984f 100644
--- a/nixos/modules/services/security/bitwarden-directory-connector-cli.nix
+++ b/nixos/modules/services/security/bitwarden-directory-connector-cli.nix
@@ -363,7 +363,11 @@ in
         assertion = cfg.organizations != { };
         message = "services.bitwarden-directory-connector-cli.organizations needs at least one organization.";
       }
-    ];
+    ]
+    ++ mapAttrsToList (name: organization: {
+      assertion = !(organization.sync.overwriteExisting && organization.sync.largeImport);
+      message = "services.bitwarden-directory-connector-cli.organizations.${name}.sync can't use overwriteExisting and largeImport together.";
+    }) cfg.organizations;
 
     users.groups."${cfg.user}" = { };
     users.users."${cfg.user}" = {
