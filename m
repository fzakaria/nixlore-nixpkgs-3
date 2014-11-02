From: "Tom Hunger" <tehunger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] Install gitlab-shell into the current sytem when gitlab is enabled.
Date: Sun, 02 Nov 2014 23:33:43 +0000
Message-ID: <4796.patch.16dc1d52c115@nixpkgs.nixlore.dev>
In-Reply-To: <4796@nixpkgs.nixlore.dev>
References: <4796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4796/commits/16dc1d52c11526893b816aa2aad4af0b8b91aea6
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required because gitlab's push depends on a .ssh/authorized_keys shell
override which needs to be a hardcoded-path.

If we use the nix path and ever update the gitlab-shell binary then all
existing authorized_keys entries will become invalid, or worse, call an old
gitlab-shell with a potential security bug.
---
 nixos/modules/services/misc/gitlab.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index 862634f37ebd..bcb05ddabce2 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -132,7 +132,7 @@ in {
 
   config = mkIf cfg.enable {
 
-    environment.systemPackages = [ gitlab-runner ];
+    environment.systemPackages = [ gitlab-runner pkgs.gitlab-shell ];
 
     assertions = [
       { assertion = cfg.databasePassword != "";
