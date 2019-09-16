From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Allow to override serviceConfig
Date: Mon, 16 Sep 2019 15:15:36 +0000
Message-ID: <41446.c531823581@nixpkgs.nixlore.dev>
In-Reply-To: <41446@nixpkgs.nixlore.dev>
References: <41446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41446#issuecomment-531823581
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@4levels: Mhm, as @jtojnar mentioned, `mkForce` should work, here is a smaller PoC with 19.03 as you mentioned:

```nix
(import "${fetchTarball channel:nixos-19.03}/nixos" {
  configuration = { lib, ... }: {
    systemd.services.kibana.serviceConfig.ExecStart = lib.mkForce "foo";
  };
}).config.system.build.units."kibana.service"
```
