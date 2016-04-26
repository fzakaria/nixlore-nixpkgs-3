From: "dsferruzza" <dsferruzza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cli mode PHP has no default configuration file
Date: Tue, 26 Apr 2016 13:42:04 +0000
Message-ID: <9625.c214749088@nixpkgs.nixlore.dev>
In-Reply-To: <9625@nixpkgs.nixlore.dev>
References: <9625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9625#issuecomment-214749088
X-GitHub-Login: dsferruzza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

I had the same problem and solved it by adding a `/etc/php.ini` file with my custom config.

``` nix
environment.etc."php.ini".text = ''
   log_error = On
  ; whatever
'';
```

PHP CLI finds it and uses it!

```
# php --ini
Configuration File (php.ini) Path: /nix/store/6fr66njps4vwrpfyq0scg5s4y0qq25xs-php-5.6.20/etc
Loaded Configuration File:         (none)
Scan for additional .ini files in: /etc
Additional .ini files parsed:      /etc/php.ini
```

It is not perfect, but it seems to work :)
