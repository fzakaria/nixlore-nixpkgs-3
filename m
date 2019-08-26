From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud update: General error: 1 no such table: oc_appconfig
Date: Mon, 26 Aug 2019 05:22:28 +0000
Message-ID: <67323.c524719736@nixpkgs.nixlore.dev>
In-Reply-To: <67323@nixpkgs.nixlore.dev>
References: <67323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67323#issuecomment-524719736
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose my db was in /var/lib/nextcloud/data/nextcloud.db (I have an owncloud.db next to it :s ) but when I load it with sqlite3 it looks empty "> .tables" returns nothing :/ is that the correct way to dump the schema.

Here are the config
```

cat /var/lib/nextcloud/config/config.php                                                                               ~
<?php
$CONFIG = array (
  'apps_paths' => 
  array (
    0 => 
    array (
      'path' => '/var/lib/nextcloud/apps',
      'url' => '/apps',
      'writable' => false,
    ),
    1 => 
    array (
      'path' => '/var/lib/nextcloud/store-apps',
      'url' => '/store-apps',
      'writable' => true,
    ),
  ),
  'datadirectory' => '/var/lib/nextcloud/data',
  'skeletondirectory' => '',
  'memcache.local' => '\\OC\\Memcache\\APCu',
  'log_type' => 'syslog',
  'passwordsalt' => 'fake',
  'secret' => 'fake',
  'dbtype' => 'sqlite3',
  'version' => '16.0.1.1',
  'overwrite.cli.url' => 'http://localhost',
  'installed' => true,
  'instanceid' => 'oc8qd89r2bcd',
  'loglevel' => 2,
  'maintenance' => false,
  'log_level' => '0',
  'app_install_overwrite' => 
  array (
    0 => 'calendar',
  ),
  'trusted_domains' => 
  array (
    0 => 'nixos.fake.net',
  ),
);
```
```

cat /var/lib/nextcloud/config/override.config.php
<?php

$CONFIG = [
  'apps_paths' => [
    [ 'path' => '/var/lib/nextcloud/apps', 'url' => '/apps', 'writable' => false ],
    [ 'path' => '/var/lib/nextcloud/store-apps', 'url' => '/store-apps', 'writable' => true ],
  ],
  'datadirectory' => '/var/lib/nextcloud/data',
  'skeletondirectory' => '',
  'memcache.local' => '\OC\Memcache\APCu',
  'log_type' => 'syslog',
  'log_level' => '0',
  
  'dbname' => 'nextcloud',
  'dbhost' => 'localhost',
  
  'dbuser' => 'nextcloud',
  
  
  
  'dbtype' => 'sqlite',
  'trusted_domains' => ["nixos.fake.net"],
];


```
Is there a backup of the database somewhere ? (I can't access the online server anymore: Internal Server Error)
