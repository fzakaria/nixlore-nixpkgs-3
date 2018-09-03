From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextcloud module: init
Date: Mon, 03 Sep 2018 03:14:36 +0000
Message-ID: <44994.rc214568515@nixpkgs.nixlore.dev>
In-Reply-To: <44994.patch.9bdd7afc28c8@nixpkgs.nixlore.dev>
References: <44994@nixpkgs.nixlore.dev> <44994.patch.9bdd7afc28c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44994#discussion_r214568515
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -0,0 +1,371 @@
> [...]
> +      };
> +
> +      services.phpfpm = {
> +        phpOptions = phpOptionsExtensions;
> +        phpPackage = pkgs.php71;
> +        pools.nextcloud = let
> +          phpAdminValues = concatStringsSep "\n" (flip mapAttrsToList phpOptions
> +            (k: v: "php_admin_value[${k}] = ${v}"));

Something weird is going on here:

```

[root@cloud:~]# cat /nix/store/jkqz260cfm0335fvpyflpvdhj1hgkqjp-nextcloud-occ/bin/nextcloud-occ
#! /nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash
cd /nix/store/wni0plnr91xlcrz2lfwr4dzlxlmb058r-nextcloud-13.0.5
exec /nix/store/bgwy6ysr8wffmy74xn9pj978gxas4n7j-sudo-1.8.23/bin/sudo -u nextcloud \
  NEXTCLOUD_CONFIG_DIR="/data/var/lib/nextcloud/config" \
  /nix/store/bmwiwi69556177ndfdg0nc6pg0j84ky1-php-7.1.21/bin/php \
  -c /nix/store/vlpanb3f5iigwkigr3ywg6zzryywkwng-php.ini\
  occ $*

[root@cloud:~]# cat /nix/store/vlpanb3f5iigwkigr3ywg6zzryywkwng-php.ini
extension=/nix/store/vfkv108a0zya61b4gxxyym4jj9fr9pyk-php-apcu-5.1.11/lib/php/extensions/apcu.so


zend_extension = opcache.so
opcache.enable = 1
k = v
k = v
k = v
k = v
k = v
k = v
k = v
k = v
k = v
k = v
k = v
k = v
k = v
k = v
k = v
k = v
k = v
```
It could be related to this line?
