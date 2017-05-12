From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling NetworkD doesn't appear to symlink the resolv.conf
Date: Fri, 12 May 2017 15:10:59 +0000
Message-ID: <25706.c301103552@nixpkgs.nixlore.dev>
In-Reply-To: <25706@nixpkgs.nixlore.dev>
References: <25706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25706#issuecomment-301103552
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using dnsmasq as a dhcpd service as well. Yep the addresses inside systemd-resolved's resolv.conf includes the upstream DNS server, and an extra backup DNS server (I think you mention something about stub resolver?). I'm fine with these extra nameservers.

At any case, what's your opinion on adding:

```
"resolv.conf".text = ''
nameserver 127.0.0.1
''
```

or 

```
"resolv.conf".source = "/run/systemd/resolve/resolv.conf";
```

To https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/networking.nix#L227

The former would make sure apps using only /etc/resolv.conf to use only dnsmasq. Whereas the latter would make apps using only /etc/resolv.conf acquire all the nameservers used by systemd-resolved.
