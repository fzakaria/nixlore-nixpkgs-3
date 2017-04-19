From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When creating a bridge interface, the bridge doesn't appear
Date: Wed, 19 Apr 2017 13:16:01 +0000
Message-ID: <16230.c295266291@nixpkgs.nixlore.dev>
In-Reply-To: <16230@nixpkgs.nixlore.dev>
References: <16230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16230#issuecomment-295266291
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 17.03, using:

```
networking.bridges = {
    br0 = { interfaces = [ "wlp6s0" ]; rtsp = true;
};
networking.interfaces = { 
    br0 = { ipAddress = "10.0.0.1"; prefixLength = 24; ipv6Address = "fd99:cbc4:692::1"; ipv6PrefixLength = 64; };
};
```

Results in some weird behaviour. First running `systemctl status network-addresses-br0.service` says "Dependency failed for Address configuration of br0." and "network-addresses-br0.service: Job network-addresses-br0.service/start failed with result 'dependency'.`. This is probably because br0 is currently down and hasn't been brought up. Then I check `systemctl status br0-netdev.service`, which shows it removing the old bridge, starting the bridge, adding bridge, and then `RTNETLINK answers: Operation not supported`. However I can then manually run `systemctl restart br0-netdev.service` which successfully brings up the bridge, and then run `systemctl restart network-addresses-br0.service` which successfully adds the ipv4 and ipv6 address to the bridge. This problem seems to stem from the `RTNETLINK answers: Operation not supported` which fails to bring up a bridge. However unlike the OP, I did see a Br0 interface. When I reboot, the changes are not persisted, and I have to do the above forced `systemctl` invocations.

I know that I'm bridging only 1 interface here, but even then it should work.
