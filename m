From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When creating a bridge interface, the bridge doesn't appear
Date: Sun, 19 Jun 2016 06:34:48 +0000
Message-ID: <16230.c226982203@nixpkgs.nixlore.dev>
In-Reply-To: <16230@nixpkgs.nixlore.dev>
References: <16230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16230#issuecomment-226982203
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is my test:
1. add new bridge `br0` to configuration (I've tested with containers' virtual interfaces)
2. `nixos-rebuild test`. Observe nothing in logs `journalctl -u br0-netdev`
3. add this line to configuration: `systemd.services.br0-netdev.wantedBy = [ "multi-user.target" ];`
4. `nixos-rebuild test`. Observe 

```
Jun 19 06:22:56 iron br0-netdev-start[12044]: Adding bridge br0...
Jun 19 06:22:56 iron systemd[1]: Started Bridge Interface br0.
```

> Since multi-user.target depends on network.target itself
> I think there are cases when one wants to reach `network.target` but doesn't want to reach `multi-user.target`. That's why there are two targets. Otherwise, yes, `multi-user` includes `network` and `network.target` is redundant.

Though now I don't know whether this is a proper fix. Maybe there is some systemd bug, or maybe there was a systemd bug that is now resolved, I don't know.

I'm on 16.03
