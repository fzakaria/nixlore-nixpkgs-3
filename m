From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdnsd service: init
Date: Fri, 12 Feb 2016 12:30:59 +0000
Message-ID: <12932.c183304390@nixpkgs.nixlore.dev>
In-Reply-To: <12932@nixpkgs.nixlore.dev>
References: <12932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12932#issuecomment-183304390
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Speaking of testing, what I had to do to produce a desired `resolve.conf` was:
1. ignoring DNS from DHCP
2. manually specifying a nameserver in network config

example configuration:

```
networking =
    { 
      dhcpcd.extraConfig =
        ''
          nooption domain_name_servers
          nohook resolv.conf
        '';
        nameservers = [ "::1" ];
    };
```
