From: "happy-river" <54728477+happy-river@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/29] nixos/mastodon: make dependencies available to Sidekiq
Date: Thu, 30 Jan 2020 05:17:39 +0000
Message-ID: <78810.patch.5a9ea7dd9da3@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810/commits/5a9ea7dd9da3571e419afda20014cd0bcd052321
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: ash lea <ashkitten@users.noreply.github.com>
---
 nixos/modules/services/web-apps/mastodon.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
index 2fc4c8deff66..31b4b04d2cbc 100644
--- a/nixos/modules/services/web-apps/mastodon.nix
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -476,6 +476,7 @@ in {
         LogsDirectory = "mastodon";
         StateDirectory = "mastodon";
       };
+      path = with pkgs; [ file imagemagick ffmpeg ];
     };
 
     services.nginx = lib.mkIf cfg.configureNginx {
