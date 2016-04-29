From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: add default php.ini
Date: Fri, 29 Apr 2016 06:47:18 +0000
Message-ID: <15018.c215639006@nixpkgs.nixlore.dev>
In-Reply-To: <15018@nixpkgs.nixlore.dev>
References: <15018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15018#issuecomment-215639006
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the PR with a new `phpOptions` module option for php-fpm.

So to recapitulate, now:
- there is a default `php.ini` for cli mode, that can be extended by creating a `/etc/php.ini` or replaced ad-hoc by using `-c` flag. -> this address #9625 
- `apache-httpd` module doesn't change, it just internally use `php.ini` in place of `php-recommended.ini` that is the same file but with a new name.
- `php-fpm` gain a new option, `phpOptions` that is similar to the one of `apache-httpd`, meaning that the ini file `php-fpm` will use is the union of the default `php.ini` and the user defined `phpOptions`.
- `php-fpm` `phpIni` option has been removed as it sole purpose was to use the `php-recommended.ini` or a custom ini file (that would likely contains lot of the default ini contents) and `phpOptions` brings more flexibility.

As a note, `apache-httpd` and `php-fpm` will also read `/etc/php.ini` and extend the settings with it contents when present as it is default php behavior.
