From: "Christian Zagrodnick" <cz@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] Don't fail to build if users are not there
Date: Mon, 09 May 2016 09:03:53 +0000
Message-ID: <15315.patch.17ad29ed9d53@nixpkgs.nixlore.dev>
In-Reply-To: <15315@nixpkgs.nixlore.dev>
References: <15315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15315/commits/17ad29ed9d532900889a00cdcdcb65a034992d9c
X-GitHub-Login: zagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not matter since non existing user/group does not need access.
---
 nixos/modules/flyingcircus/platform/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/flyingcircus/platform/default.nix b/nixos/modules/flyingcircus/platform/default.nix
index 2bbece1b4431..bcd8a7ce1921 100644
--- a/nixos/modules/flyingcircus/platform/default.nix
+++ b/nixos/modules/flyingcircus/platform/default.nix
@@ -257,9 +257,11 @@ in
 
     system.activationScripts.journal = ''
       # Ensure journal access for privileged users.
-      ${pkgs.acl}/bin/setfacl -n -m g:service:r /var/log/journal/*/system.journal
-      ${pkgs.acl}/bin/setfacl -n -m g:admins:r /var/log/journal/*/system.journal
-      ${pkgs.acl}/bin/setfacl -n -m g:sudo-srv:r /var/log/journal/*/system.journal
+      # This fails if the users are not there (hence || true). This does not
+      # matter though: a non existing user/group does not need access.
+      ${pkgs.acl}/bin/setfacl -n -m g:service:r /var/log/journal/*/system.journal || true
+      ${pkgs.acl}/bin/setfacl -n -m g:admins:r /var/log/journal/*/system.journal || true
+      ${pkgs.acl}/bin/setfacl -n -m g:sudo-srv:r /var/log/journal/*/system.journal || true
     '';
 
     environment.etc = (
