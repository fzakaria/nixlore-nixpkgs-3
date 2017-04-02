From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lighttpd: add Nextcloud sub-service
Date: Sun, 02 Apr 2017 07:53:25 +0000
Message-ID: <19703.c290970950@nixpkgs.nixlore.dev>
In-Reply-To: <19703@nixpkgs.nixlore.dev>
References: <19703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19703#issuecomment-290970950
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See this gist, you just set `$NEXTCLOUD_CONFIG_DIR` in PHP and serve from `${pkgs.nextcloud}`: https://gist.github.com/schneefux/22b75d2bd3e4e754ba1684f1d1e93271

My config.php has this
```php
  'datadirectory' => '/var/lib/nextcloud/data',
  'apps_paths' =>
  array (
    0 =>
    array (
      'path' => '/var/lib/nextcloud/apps',
      'url' => '/apps_addon',
      'writable' => true,
    ),
    1 =>
    array (
      'path' => OC::$SERVERROOT.'/apps',
      'url' => '/apps_internal',
      'writable' => false,
    ),
  ),
```
In my nginx.conf I have
```nginx
                location ^~ /apps_addon {
                        alias /var/lib/nextcloud/apps;
                }
                location ^~ /apps_internal {
                        alias ${pkgs.nextcloud}/apps;
                }
```
