From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uwsgi not finding python packages
Date: Mon, 23 Apr 2018 20:10:49 +0000
Message-ID: <28429.c383706648@nixpkgs.nixlore.dev>
In-Reply-To: <28429@nixpkgs.nixlore.dev>
References: <28429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28429#issuecomment-383706648
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also ran into this recently, but got it working by making the plugin for the vassal explicit.

```nix
{ config, lib, pkgs, ... }:
{
  services.uwsgi.enable = true;
  services.uwsgi.plugins = [ "python3" ];
  services.uwsgi.instance.type = "emperor";
  services.uwsgi.instance.vassals.foo.type = "normal";
  services.uwsgi.instance.vassals.foo.plugin = "python3";
  services.uwsgi.instance.vassals.foo.module = "foosite.wsgi:application";
  # ...
}
```
