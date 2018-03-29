From: "WhittlesJr" <WhittlesJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Synergy: Autostart option starts regardless of whether X11 is up.
Date: Thu, 29 Mar 2018 19:27:27 +0000
Message-ID: <9468.c377345861@nixpkgs.nixlore.dev>
In-Reply-To: <9468@nixpkgs.nixlore.dev>
References: <9468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9468#issuecomment-377345861
X-GitHub-Login: WhittlesJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is probably still relevant, and I think your suggestion is probably a good one, @pbogdan . 

With this config:

```
  services.synergy.client = {
    enable = true;
    serverAddress = "10.200.84.84:24800";
    autoStart = true;
  };
```
out of the box, I get the following:

```
● synergy-client.service - Synergy client
   Loaded: loaded (/nix/store/ghl8blfgkd7gxb6lraan72haz2csdqh5-unit-synergy-client.service/synergy-client.service; enabled; vendor preset: enabled)
   Active: active (running) since Thu 2018-03-29 15:09:59 EDT; 4s ago
 Main PID: 1127 (synergyc)
    Tasks: 3 (limit: 4561)
   CGroup: /system.slice/synergy-client.service
           └─1127 /nix/store/q21j0hz2hc218da0fs9lzillvh99wxlp-synergy-1.8.8/bin/synergyc -f 10.200.84.84:24800

Mar 29 15:09:59 npusdbnnixbox1 systemd[1]: Started Synergy client.
Mar 29 15:09:59 npusdbnnixbox1 synergyc[1127]: No protocol specified
Mar 29 15:09:59 npusdbnnixbox1 synergyc[1127]: [2018-03-29T15:09:59] WARNING: secondary screen unavailable: unable to open screen
```

But if I kill the service and start the synergyc command manually as my unprivileged desktop user, it works just fine:

```
[15:11 alexj@npusdbnnixbox1 ~] 
> /nix/store/q21j0hz2hc218da0fs9lzillvh99wxlp-synergy-1.8.8/bin/synergyc -f 10.200.84.84:24800
[2018-03-29T15:11:37] NOTE: started client
[2018-03-29T15:11:37] NOTE: connecting to '10.200.84.84': 10.200.84.84:24800
[2018-03-29T15:11:37] NOTE: connected to server
```
