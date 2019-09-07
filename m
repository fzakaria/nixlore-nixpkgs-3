From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tinc: remove ordering dependency on network.target
Date: Sat, 07 Sep 2019 07:39:54 +0000
Message-ID: <60231.c529083169@nixpkgs.nixlore.dev>
In-Reply-To: <60231@nixpkgs.nixlore.dev>
References: <60231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60231#issuecomment-529083169
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added
```nix
{
        wantedBy = lib.mkForce ["sys-subsystem-net-devices-tinc.lugnet.device"];
        before = lib.mkForce [];
        partOf = ["sys-subsystem-net-devices-tinc.lugnet.device"];
        after = ["sys-subsystem-net-devices-tinc.lugnet.device"];
        serviceConfig.Type = lib.mkForce "simple";
        serviceConfig.Restart = "on-failure";
        serviceConfig.RestartSec = 10;
}
```
to `systemd.services.network-{addresses,link}."tinc.foo"` in my own config, which seems to work. but might include some unnecessary bits…
