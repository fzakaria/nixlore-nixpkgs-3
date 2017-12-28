From: "Kosyrev Serge" <serge.kosyrev@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] buildkite-agent: change hooksPath type to 'path' (and prevent it from hitting the store)
Date: Thu, 28 Dec 2017 12:09:39 +0000
Message-ID: <33133.patch.a423d5e21259@nixpkgs.nixlore.dev>
In-Reply-To: <33133@nixpkgs.nixlore.dev>
References: <33133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33133/commits/a423d5e21259bc052e22379871e2e3bef95eef9a
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3aec59c99ff6692468a069fa8a8d6a05000fca81)
Signed-off-by: Domen Kožar <domen@dev.si>
---
 .../modules/services/continuous-integration/buildkite-agent.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/buildkite-agent.nix b/nixos/modules/services/continuous-integration/buildkite-agent.nix
index 62ab1157d098..ac6514dfb37e 100644
--- a/nixos/modules/services/continuous-integration/buildkite-agent.nix
+++ b/nixos/modules/services/continuous-integration/buildkite-agent.nix
@@ -49,7 +49,7 @@ in
       };
 
       hooksPath = mkOption {
-        type = types.str;
+        type = types.path;
         default = "${pkgs.buildkite-agent}/share/hooks";
         defaultText = "${pkgs.buildkite-agent}/share/hooks";
         description = ''
