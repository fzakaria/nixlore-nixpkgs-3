From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: service.nextcloud.config.adminpassFile doesn't accept space-separated passwords
Date: Sat, 06 Mar 2021 20:06:54 +0000
Message-ID: <49487.c792043905@nixpkgs.nixlore.dev>
In-Reply-To: <49487@nixpkgs.nixlore.dev>
References: <49487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49487#issuecomment-792043905
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that this has been fixed by:

> commit caa725a6fdd5b914f9ac2978c2ed2771440fd4d9
> Author: Robbert Gurdeep Singh <git@beardhatcode.be>
> Date:   Sun Dec 20 17:16:11 2020 +0100
>
>     nixos/nextcloud: fix missing quotes arround $* in occ wrapper and replace with $@
>
>     This will allow this to work:
>         nextcloud-occ config:app:set theming slogan --value="A place for testing"
```
diff --git nixos/modules/services/web-apps/nextcloud.nix nixos/modules/services/web-apps/nextcloud.nix
index 0dad85d681a..da019aa2507 100644
--- nixos/modules/services/web-apps/nextcloud.nix
+++ nixos/modules/services/web-apps/nextcloud.nix
@@ -39,7 +39,7 @@ let
     export NEXTCLOUD_CONFIG_DIR="${cfg.home}/config"
     $sudo \
       ${phpPackage}/bin/php \
-      occ $*
+      occ "$@"
   '';
 
   inherit (config.system) stateVersion;
```
