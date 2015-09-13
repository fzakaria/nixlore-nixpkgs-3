From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordpress: execute the extraConfig before loading wp-settings.php
Date: Sun, 13 Sep 2015 08:26:36 +0000
Message-ID: <9733.c139851025@nixpkgs.nixlore.dev>
In-Reply-To: <9733@nixpkgs.nixlore.dev>
References: <9733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9733#issuecomment-139851025
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since my apache (running Wordpress) is behind an nginx proxy I need to set `extraConfig` to the following:

``` php
define('FORCE_SSL_ADMIN', true);
if ($_SERVER['HTTP_X_FORWARDED_PROTO'] == 'https')
  $_SERVER['HTTPS']='on';

define('WP_SITEURL', 'https://${cfg.hostname}');
define('WP_HOME',    'https://${cfg.hostname}');
```

`wp-settings.php` checks for several of these settings and performs some needed initialisation work. So it needs to be loaded after these properties have been set.
