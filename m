From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/roundcube: provide path to mime.types file
Date: Sat, 11 Jan 2020 22:51:40 +0000
Message-ID: <77532.patch.b5d692e12336@nixpkgs.nixlore.dev>
In-Reply-To: <77532@nixpkgs.nixlore.dev>
References: <77532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77532/commits/b5d692e12336b594c12c6ee1a21e7c3181c6ed98
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes this warning:
WARNING: Mimetype to file extension mapping doesn't work properly!
---
 nixos/modules/services/mail/roundcube.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
index 22c14666a3a7..0bb0eaedad50 100644
--- a/nixos/modules/services/mail/roundcube.nix
+++ b/nixos/modules/services/mail/roundcube.nix
@@ -108,6 +108,7 @@ in
       $config['max_message_size'] = '25M';
       $config['plugins'] = [${concatMapStringsSep "," (p: "'${p}'") cfg.plugins}];
       $config['des_key'] = file_get_contents('/var/lib/roundcube/des_key');
+      $config['mime_types'] = '${pkgs.nginx}/conf/mime.types';
       ${cfg.extraConfig}
     '';
 
