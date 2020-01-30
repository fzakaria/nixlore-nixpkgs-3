From: "Happy River" <happyriver93@runbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/29] nixos/mastodon: make it easier to run 'rake db:migrate'
Date: Thu, 30 Jan 2020 05:17:31 +0000
Message-ID: <78810.patch.7a113f2700e7@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810/commits/7a113f2700e7672b322b2d7bfb254975755470b8
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/mastodon.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
index 58e6f9f6466e..12f87ac988dc 100644
--- a/nixos/modules/services/web-apps/mastodon.nix
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -521,6 +521,7 @@ in {
       (lib.mkIf (cfg.user == "mastodon") {
         mastodon = {
           isSystemUser = true;
+          home = cfg.package;
           inherit (cfg) group;
         };
       })
