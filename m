From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling NetworkD doesn't appear to symlink the resolv.conf
Date: Fri, 12 May 2017 07:37:22 +0000
Message-ID: <25706.c301006318@nixpkgs.nixlore.dev>
In-Reply-To: <25706@nixpkgs.nixlore.dev>
References: <25706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25706#issuecomment-301006318
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Can you explain what you mean here? Why would dnsmasq not resolve local queries with such a patch? My manually symlinked /etc/resolv.conf currently has:

```
nameserver 127.0.0.1
nameserver 192.168.88.1
nameserver 202.171.191.10
```

I had networkd enabled, dnsmasq enabled, `resolveLocalQueries = true`, but without explicit `networking.nameservers = [ "127.0.0.1" ];`. Something in NixOS modules or systemd-networkd will put "nameserver 127.0.0.1" there. Therefore local queries should still be resolved right?

In fact `dig google.com` shows that it's 127.0.0.1 that's resolving my query.
