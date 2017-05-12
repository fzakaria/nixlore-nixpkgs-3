From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling NetworkD doesn't appear to symlink the resolv.conf
Date: Fri, 12 May 2017 08:17:45 +0000
Message-ID: <25706.c301014320@nixpkgs.nixlore.dev>
In-Reply-To: <25706@nixpkgs.nixlore.dev>
References: <25706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25706#issuecomment-301014320
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I understand, to make sure dnsmasq is the only resolver, we must only have `nameserver 127.0.0.1` there, otherwise as you said, the other nameservers may be used.

Still I think there should be better solution than:

```
networking.nameservers = [ "127.0.0.1" ];
services.dnsmasq.resolveLocalQueries = false;
```

Since resolveLocalQueries sets `networking.nameservers = [ "127.0.0.1" ];` anyway, then instead of making it a symlink, we should write the actual file here: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/networking.nix#L227

Something like:

```
"resolv.conf".text = ''
nameserver 127.0.0.1
''
```

It can be done because dnsmasqResolve comes from these 2 booleans: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/networking.nix#L10-L11

Then it should be mentioned that resolveLocalQueries is not just resolveLocalQueries but actually "resolveAllQueriesLocally".

A further question might then be why does systemd-networkd have the 2 extra DNS addresses to its resolv.conf, would that also allow usage of other nameservers beyond 127.0.0.1, even after setting resolveLocalQueries = true.
