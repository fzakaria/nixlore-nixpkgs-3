From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [NixOS] systemd-networkd-wait-online.service fails with bridge interfaces configured
Date: Sun, 09 Dec 2018 11:30:44 +0000
Message-ID: <30904.c445529610@nixpkgs.nixlore.dev>
In-Reply-To: <30904@nixpkgs.nixlore.dev>
References: <30904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30904#issuecomment-445529610
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used this for a while, but it was not really practical (especially when adding or removing interfaces). Also, if a service really depends on network, this may lead the service to fail.

I use this now (which is more adequate for fixing the specific ipv6 issue): 
```nix
  systemd.network.networks = mkIf (!config.networking.enableIPv6) (mapAttrs' (name: value: nameValuePair ("40-${name}") ({ networkConfig.IPv6AcceptRA = "no"; networkConfig.LinkLocalAddressing = "no";}) ) config.networking.interfaces);
```
