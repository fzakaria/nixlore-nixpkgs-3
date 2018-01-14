From: "Kosyrev Serge" <serge.kosyrev@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] buildkite-agent: change hooksPath type to 'path' (and prevent it from hitting the store)
Date: Sun, 14 Jan 2018 00:00:37 +0000
Message-ID: <33844.patch.3aec59c99ff6@nixpkgs.nixlore.dev>
In-Reply-To: <33844@nixpkgs.nixlore.dev>
References: <33844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33844/commits/3aec59c99ff6692468a069fa8a8d6a05000fca81
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/continuous-integration/buildkite-agent.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/buildkite-agent.nix b/nixos/modules/services/continuous-integration/buildkite-agent.nix
index 8234fbe0e7e8..c2f00cf7ff6e 100644
--- a/nixos/modules/services/continuous-integration/buildkite-agent.nix
+++ b/nixos/modules/services/continuous-integration/buildkite-agent.nix
@@ -32,7 +32,7 @@ in
       };
 
       hooksPath = mkOption {
-        type = types.str;
+        type = types.path;
         default = "${pkgs.buildkite-agent}/share/hooks";
         defaultText = "${pkgs.buildkite-agent}/share/hooks";
         description = ''
@@ -107,7 +107,7 @@ in
             token="${catOrLiteral cfg.token}"
             name="${cfg.name}"
             meta-data="${cfg.meta-data}"
-            hooks-path="${cfg.hooksPath}"
+            hooks-path="${toString cfg.hooksPath}"
             build-path="/var/lib/buildkite-agent/builds"
             bootstrap-script="${pkgs.buildkite-agent}/share/bootstrap.sh"
             EOF
