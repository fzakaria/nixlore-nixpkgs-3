From: "Happy River" <happyriver93@runbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/29] nixos/mastodon: use writeShellScriptBin
Date: Thu, 30 Jan 2020 05:17:34 +0000
Message-ID: <78810.patch.3083fc136548@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810/commits/3083fc1365481c1a93129237914e542e3ca3252b
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/mastodon.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
index 455f62da9b29..2199f879fa8e 100644
--- a/nixos/modules/services/web-apps/mastodon.nix
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -35,16 +35,11 @@ let
       ] else []
     ) env))));
 
-  mastodonEnv = pkgs.runCommand "mastodon-env" { preferLocalBuild = true; } ''
-    mkdir -p $out/bin
-    cat > $out/bin/mastodon-env << EOF
-    #!${pkgs.bash}/bin/bash
+  mastodonEnv = pkgs.writeShellScriptBin "mastodon-env" ''
     set -a
     source "${envFile}"
     source /var/lib/mastodon/.secrets_env
     eval -- "\$@"
-    EOF
-    chmod +x $out/bin/mastodon-env
   '';
 
 in {
