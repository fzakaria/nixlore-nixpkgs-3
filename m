From: "Jeremy Fleischman" <me@jfly.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/librespeed: make gixy happy
Date: Sun, 27 Dec 2026 18:30:33 +0000
Message-ID: <608161.patch.d4fb0a297a86@nixpkgs.nixlore.dev>
In-Reply-To: <608161@nixpkgs.nixlore.dev>
References: <608161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608161/commits/d4fb0a297a86727df93f03c52af93d0bc4871825
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We recently switched to a newer version of gixy, which comes with a
bunch of new checks. See
<https://github.com/NixOS/nixpkgs/commit/8b923b8a147b4bfa491104dfceb5f37d33446905>

Our new gixy does not like the `proxy_buffering off;` directive we use here
(<https://gixy.io/plugins/proxy_buffering_off/>), but it's necessary.
---
 nixos/modules/services/web-apps/librespeed.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/librespeed.nix b/nixos/modules/services/web-apps/librespeed.nix
index 57274d278509..76a7cbfdccb3 100644
--- a/nixos/modules/services/web-apps/librespeed.nix
+++ b/nixos/modules/services/web-apps/librespeed.nix
@@ -316,8 +316,13 @@ in
         settings = lib.mapAttrs (n: v: lib.mkDefault v) opt.settings.default;
       };
 
-      nginx.virtualHosts = lib.mkIf (cfg.frontend.enable && cfg.frontend.useNginx) {
-        ${cfg.domain} = {
+      nginx = lib.mkIf (cfg.frontend.enable && cfg.frontend.useNginx) {
+        checkConfig.skips = [
+          # Disabling proxy buffering is necessary to get accurate test results.
+          # Otherwise you're just measuring the speed between nginx and librespeed!
+          "proxy_buffering_off"
+        ];
+        virtualHosts.${cfg.domain} = {
           forceSSL = true;
           locations = {
             "/".root = librespeedAssets;
