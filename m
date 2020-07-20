From: "Zhen-hao" <Zhen-hao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support network-namespace based wireguard vpn setup [feature request]
Date: Mon, 20 Jul 2020 13:29:51 +0000
Message-ID: <52411.c661040396@nixpkgs.nixlore.dev>
In-Reply-To: <52411@nixpkgs.nixlore.dev>
References: <52411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52411#issuecomment-661040396
X-GitHub-Login: Zhen-hao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> see also: https://discourse.nixos.org/t/run-systemd-service-in-network-namespace/

@matthias-t  can you please be more explicit how to use your solution to routing all traffic via Wireguard? I tried to follow your blog but it seems I cannot connect to the `wg` service which runs Wireguard.

I don't know if the following part is relevant in this case.
```
{ ... }: {
  systemd.services.<service> = {
    bindsTo = [ "wg.service" ];
    after = [ "wg.service" ];
    unitConfig.JoinsNamespaceOf = "netns@wg.service";
    serviceConfig.PrivateNetwork = true;
  };
}
```
