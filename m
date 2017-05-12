From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling NetworkD doesn't appear to symlink the resolv.conf
Date: Fri, 12 May 2017 14:16:44 +0000
Message-ID: <25706.c301088838@nixpkgs.nixlore.dev>
In-Reply-To: <25706@nixpkgs.nixlore.dev>
References: <25706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25706#issuecomment-301088838
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"resolveAllQueriesLocally" sounds like it would not use other recursive nameserver but process queries on its own (by querying root server directly) . The reason why you see additional entries, that those are come from dhcp. Systemd-resolved, which is currently enabled on your system, will take
nameserver server from its configuration:

```
cat /etc/systemd/resolved.conf 
[Resolve]
DNS=127.0.0.1 # this option was set by networking.nameservers = [ "127.0.0.1" ];
LLMNR=true
DNSSEC=false
```

And will combine it with the nameserver it got from systemd-networkd. You can disable this behavior
by toggling `UseDNS=` (https://github.com/Mic92/nixos-configuration/blob/master/network-configuration.nix#L222). If resolved is enabled, you will also see a stub resolver added to your system (libnss_resolv.so).

```
#/etc/nsswitch.conf
passwd:    files mymachines
group:     files mymachines
shadow:    files

hosts:     files mymachines resolv [!UNAVAIL=return] dns myhostname
networks:  files

ethers:    files
services:  files
protocols: files
rpc:       files
```

systemd-resolved is smarter then the glibc resolver. It will always prefer the nameserver, you specified in configuration and fallback to other nameserver if the first one is down. It also has the concept of interfaces, so if it get an nameserver via an interface it will only use it on this interface including search domains. But the libnss_resolv.so will not work at the moment until is https://github.com/NixOS/nixpkgs/pull/21178 merged.
