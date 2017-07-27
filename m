From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/networking-interfaces: make static routes configurable
Date: Thu, 27 Jul 2017 17:49:32 +0000
Message-ID: <27688.c318436476@nixpkgs.nixlore.dev>
In-Reply-To: <27688@nixpkgs.nixlore.dev>
References: <27688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27688#issuecomment-318436476
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> First disadvantage of networking.localCommands

It works for me: the service is restarted when switching configuration.
```
sudo nixos-rebuild test
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/s7i31b3662wz6w6bdzgvkxmbisanmwhq-unit-script.drv
  /nix/store/q4dwrsxs02wq5hh2mq2vzjrjjljhsy33-unit-network-local-commands.service.drv
  /nix/store/h9g94ch8hcspb1xbs9vc3jyy1ginfv24-system-units.drv
  /nix/store/hic1dx0jkw2nc27hxp77wfjirlswvr3w-etc.drv
  /nix/store/p84zvmg9qm4xqi6w5m7aqd4slmmwfpj6-nixos-system-wigfrid-17.09pre111388.00512470ec.drv
building path(s) ‘/nix/store/1kq8q6aknx7rb240drr2v67n03jgmzgy-unit-script’
building path(s) ‘/nix/store/mgj9rqqs4rxizficaqz6dgqv5zj3gvxg-unit-network-local-commands.service’
building path(s) ‘/nix/store/r9h74dlv3qdxfhdks1mspqxvcp893598-system-units’
building path(s) ‘/nix/store/3pqd81nsx28k0gl3ihw1wy0z630cpnyq-etc’
building path(s) ‘/nix/store/jxz4wm0f24nwfx0vhkmx1fgvx5sskgqd-nixos-system-wigfrid-17.09pre111388.00512470ec’
stopping the following units: network-local-commands.service
activating the configuration...
setting up /etc...
setting up tmpfiles
starting the following units: network-local-commands.service
```

> Also, same work 3 years ago: #3929

Thanks. I'll try to adapt those changes to the new network-interfaces.
