From: "gimura" <gimura0001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cgit: fix nginx config
Date: Sun, 27 Dec 2026 21:34:54 +0000
Message-ID: <608231.patch.6e4fbfcf6316@nixpkgs.nixlore.dev>
In-Reply-To: <608231@nixpkgs.nixlore.dev>
References: <608231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608231/commits/6e4fbfcf6316c1c9ba9c341a141fb820ee7f50c1
X-GitHub-Login: gimura2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add anchors to regex expressions to prevent gixy fail.
---
 nixos/modules/services/networking/cgit.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/cgit.nix b/nixos/modules/services/networking/cgit.nix
index af5c28d3872c..76115abccb0d 100644
--- a/nixos/modules/services/networking/cgit.nix
+++ b/nixos/modules/services/networking/cgit.nix
@@ -305,7 +305,7 @@ in
               }
             ))
             // lib.optionalAttrs cfg.gitHttpBackend.enable {
-              "~ ${regexLocation cfg}/.+/(info/refs|git-upload-pack)" = {
+              "~ ^${regexLocation cfg}/.+/(info/refs|git-upload-pack)$" = {
                 fastcgiParams = rec {
                   SCRIPT_FILENAME = "${pkgs.git}/libexec/git-core/git-http-backend";
                   GIT_PROJECT_ROOT = gitProjectRoot name cfg;
