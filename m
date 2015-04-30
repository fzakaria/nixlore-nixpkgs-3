From: "jtbuchanan" <jtbuchanan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.rsyslogd.enable = true causes rebuild to fail (hvm instances)
Date: Thu, 30 Apr 2015 14:26:58 +0000
Message-ID: <7634.c97817677@nixpkgs.nixlore.dev>
In-Reply-To: <7634@nixpkgs.nixlore.dev>
References: <7634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7634#issuecomment-97817677
X-GitHub-Login: jtbuchanan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran again, same error.

It seems the issue may be HVM.

Configuration: 

```
[root@ip-172-30-2-16:/etc/nixos]# cat configuration.nix
{ config, pkgs, ...}:
{
  imports = [ ./amazon-base-config.nix ];
  ec2.hvm = true;
  services.rsyslogd.enable = true;
}
```

I just spun up a paravirtual version now, and that works. 

Updating the issue name to represent hvm instances 

Thank you
