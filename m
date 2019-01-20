From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: incorrect hostname --fqdn
Date: Sun, 20 Jan 2019 21:00:12 +0000
Message-ID: <10183.c455901949@nixpkgs.nixlore.dev>
In-Reply-To: <10183@nixpkgs.nixlore.dev>
References: <10183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10183#issuecomment-455901949
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this problem consistently, but removing `myhostname` from nsswitch.conf fixed it for me.

I also needed

```nix
{ config, ... }:

{
  networking.hosts = with config.networking;
    { "127.0.1.1" = [ "${hostname}.${domain}" ]; };
}
```
