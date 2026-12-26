From: "Victor Payno" <vpayno.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cgit: fix unanchored nginx location regex
Date: Sat, 26 Dec 2026 18:23:19 +0000
Message-ID: <607724.patch.b4be92453af6@nixpkgs.nixlore.dev>
In-Reply-To: <607724@nixpkgs.nixlore.dev>
References: <607724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607724/commits/b4be92453af66e600af039ff7aa76bb1144e6981
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```text
==================== Results ===================

>> Problem: [unanchored_regex] Regular expression without anchors matches anywhere in the input.
Description: A regular expression without anchors matches its pattern anywhere in the request URI or host name, so it also applies to requests it was not written for.
Additional info: https://gixy.io/plugins/unanchored_regex/
Reason: This regular expression, or one of its alternatives, is not anchored with `^` or `$`, so it can match anywhere in the input.
Pseudo config:

server {
        server_name cloud1.homelab.local;

        location ~ /cgit/.+/(info/refs|git-upload-pack) {
        }
}

==================== Summary ===================
```
---
 nixos/modules/services/networking/cgit.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/cgit.nix b/nixos/modules/services/networking/cgit.nix
index af5c28d3872c..ef16af221659 100644
--- a/nixos/modules/services/networking/cgit.nix
+++ b/nixos/modules/services/networking/cgit.nix
@@ -305,7 +305,7 @@ in
               }
             ))
             // lib.optionalAttrs cfg.gitHttpBackend.enable {
-              "~ ${regexLocation cfg}/.+/(info/refs|git-upload-pack)" = {
+              "~ ^${regexLocation cfg}/.+/(info/refs|git-upload-pack)" = {
                 fastcgiParams = rec {
                   SCRIPT_FILENAME = "${pkgs.git}/libexec/git-core/git-http-backend";
                   GIT_PROJECT_ROOT = gitProjectRoot name cfg;
