From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The hydra module in Nixpkgs doesn't honor the "port" option
Date: Wed, 08 Jun 2016 21:24:00 +0000
Message-ID: <16074.c224732925@nixpkgs.nixlore.dev>
In-Reply-To: <16074@nixpkgs.nixlore.dev>
References: <16074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16074#issuecomment-224732925
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems none of the arguments passed are taken in account:

```
$ /nix/store/al5xxcdp7750k01wb6zddvckdgc20vjw-hydra-2016-04-15/bin/hydra-server -f -p 8080 --max_spare_servers 5 --max_servers 25 --max_requests 100 --background
Unknown option: f
[warn] Unicode::Encoding plugin is auto-applied, please remove this from your appclass and make sure to define "encoding" config
DEPRECATION WARNING: The Regex dispatch type is deprecated.
  It is recommended that you convert Regex and LocalRegex 
  methods to Chained methods. at /nix/store/naxjf7f9370hajz4z0la62fkmrkkrg1i-hydra-perl-deps/lib/perl5/site_perl/5.22.2/Catalyst/DispatchType/Regex.pm line 210.
2016/06/08-22:23:20 Starman::Server (type Net::Server::PreFork) starting! pid(14866)
Resolved [*]:3000 to [0.0.0.0]:3000, IPv4
Binding to TCP port 3000 on host 0.0.0.0 with IPv4
Setting gid to "498 498 1 57 67 72 498"
Starman: Accepting connections at http://*:3000/
```
