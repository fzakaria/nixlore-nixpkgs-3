From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordpress: allow extending Wordpress's .htaccess file
Date: Fri, 11 Sep 2015 20:37:28 +0000
Message-ID: <9773.c139656177@nixpkgs.nixlore.dev>
In-Reply-To: <9773@nixpkgs.nixlore.dev>
References: <9773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9773#issuecomment-139656177
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just wanted to note, that i changed this like so:

```
services.httpd = {
  enable = true;
  logPerVirtualHost = true;
  ...
  extraModules = [
    { name = "php5"; path = "${pkgs.php}/modules/libphp5.so"; }
    { name = "deflate"; path = "${pkgs.apacheHttpd}/modules/mod_deflate.so"; }
  ];
  phpOptions = ''
    upload_max_filesize = 32M
  '';
```

but using **.htaccess** is another valid way of doing it.
