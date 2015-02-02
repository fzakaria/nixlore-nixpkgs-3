From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.httpd.phpOptions doesn't seem to work.
Date: Mon, 02 Feb 2015 08:45:00 +0000
Message-ID: <6089.c72422680@nixpkgs.nixlore.dev>
In-Reply-To: <6089@nixpkgs.nixlore.dev>
References: <6089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6089#issuecomment-72422680
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK phpOptions and enablePHP does only work on submodules.

I do not use any of these options to get a working php.ini because I had the same issue 1 year ago

```
{config, pkgs, ...}:

let

phpOptions = pkgs.writeText "php.ini" ''
  date.timezone = "Europe/Berlin"
'';

phpIni = pkgs.runCommand "php.ini"
{

}
''
  cat ${pkgs.php}/etc/php-recommended.ini > $out
  cat ${phpOptions} >> $out
'';
in

with pkgs.lib;

{
  environment.etc.phpIniFile = {
    source = phpIni;
    target = "php.ini";
  };
}
```

This writes a /etc/php.ini file which is used by PHP automatically.
