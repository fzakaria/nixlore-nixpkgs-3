From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/22] nixos/bitwarden-directory-connector-cli: inherit maintainers from package
Date: Tue, 29 Dec 2026 09:56:39 +0000
Message-ID: <608865.patch.f9885159823a@nixpkgs.nixlore.dev>
In-Reply-To: <608865@nixpkgs.nixlore.dev>
References: <608865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608865/commits/f9885159823a238e92df2d649c759c5e8953c04f
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229095639.Pdm7Iy9ckNdk2mq5iwpaDrRfi0lHqJCHNmCwHM4yD20@z>

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../services/security/bitwarden-directory-connector-cli.nix     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/bitwarden-directory-connector-cli.nix b/nixos/modules/services/security/bitwarden-directory-connector-cli.nix
index f562c636392f..c0d72fbc07b9 100644
--- a/nixos/modules/services/security/bitwarden-directory-connector-cli.nix
+++ b/nixos/modules/services/security/bitwarden-directory-connector-cli.nix
@@ -334,5 +334,5 @@ in
     };
   };
 
-  meta.maintainers = with maintainers; [ Silver-Golden ];
+  meta = { inherit (pkgs.bitwarden-directory-connector-cli.meta) maintainers; };
 }
