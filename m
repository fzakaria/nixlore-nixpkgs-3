From: "Christian Theune" <ct@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] Allow system journal access to privileged users.
Date: Mon, 09 May 2016 09:36:14 +0000
Message-ID: <15317.patch.bf50984f0159@nixpkgs.nixlore.dev>
In-Reply-To: <15317@nixpkgs.nixlore.dev>
References: <15317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15317/commits/bf50984f01599536f4769d470dd77e4359d656eb
X-GitHub-Login: zagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re #20505
---
 nixos/modules/flyingcircus/platform/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/flyingcircus/platform/default.nix b/nixos/modules/flyingcircus/platform/default.nix
index 0ac82be547a0..10e2e91ee93c 100644
--- a/nixos/modules/flyingcircus/platform/default.nix
+++ b/nixos/modules/flyingcircus/platform/default.nix
@@ -253,6 +253,13 @@ in
       install -d -m 0755 /srv
     '';
 
+    system.activationScripts.journal = ''
+      # Ensure journal access for privileged users.
+      ${pkgs.acl}/bin/setfacl -n -m g:service:r /var/log/journal/*/system.journal
+      ${pkgs.acl}/bin/setfacl -n -m g:admins:r /var/log/journal/*/system.journal
+      ${pkgs.acl}/bin/setfacl -n -m g:sudo-srv:r /var/log/journal/*/system.journal
+    '';
+
     environment.etc = (
       lib.optionalAttrs (lib.hasAttrByPath ["parameters" "directory_secret"] cfg.enc)
       { "directory.secret".text = cfg.enc.parameters.directory_secret;
