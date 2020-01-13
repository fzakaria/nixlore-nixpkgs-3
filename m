From: "Thilo Billerbeck" <thilo.billerbeck@officerent.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] fixed undefined option in gitlab service
Date: Mon, 13 Jan 2020 19:55:01 +0000
Message-ID: <77639.patch.3b4cbd98f0b0@nixpkgs.nixlore.dev>
In-Reply-To: <77639@nixpkgs.nixlore.dev>
References: <77639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77639/commits/3b4cbd98f0b09aabcf9b2c9df485513ebc7dc611
X-GitHub-Login: thilobillerbeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitlab.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index c76fcff946b8..62bf5830e2cf 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -397,7 +397,7 @@ in {
         };
         host = mkOption {
           type = types.str;
-          default = services.gitlab.host;
+          default = config.services.gitlab.host;
           description = "GitLab container registry host name.";
         };
         port = mkOption {
