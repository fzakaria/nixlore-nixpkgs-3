From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos: xdg: create `/share/mime/packages` if it doesn't exist
Date: Sat, 08 Sep 2018 21:47:16 +0000
Message-ID: <46399.patch.d1155a85b6f4@nixpkgs.nixlore.dev>
In-Reply-To: <46399@nixpkgs.nixlore.dev>
References: <46399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46399/commits/d1155a85b6f48f507f02076fb8d607eea26719f0
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`update-mime-database` bugs out when this directory does not exists.

How to trigger the bug this fixes:

```
users.users."user" = {
  uid = 1000;
  group = "user";
  home = "/home/user";
  packages = [ pkgs.firefoxPackages.firefox ];
};
```
---
 nixos/modules/config/xdg/mime.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/config/xdg/mime.nix b/nixos/modules/config/xdg/mime.nix
index c1deb94c2473..8bd5df1d3a8a 100644
--- a/nixos/modules/config/xdg/mime.nix
+++ b/nixos/modules/config/xdg/mime.nix
@@ -24,6 +24,7 @@ with lib;
 
     environment.extraSetup = ''
       if [ -w $out/share/mime ]; then
+          mkdir -p $out/share/mime/packages
           XDG_DATA_DIRS=$out/share ${pkgs.shared-mime-info}/bin/update-mime-database -V $out/share/mime > /dev/null
       fi
 
