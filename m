From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Various software refuses to bind to it's listenaddress
Date: Tue, 15 Oct 2019 08:07:31 +0000
Message-ID: <71106.c542092239@nixpkgs.nixlore.dev>
In-Reply-To: <71106@nixpkgs.nixlore.dev>
References: <71106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71106#issuecomment-542092239
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was looking to see if this is a systemd bug, but this behaviour is documented. It's not a bug. From the `systemd-networkd` man page (emphasis mine):

>  systemd-networkd will manage network addresses and routes for any link for which it finds a .network file with an appropriate [Match] section, see systemd.network(5). **For those links, it will flush existing network  addresses and routes when bringing up the device.**

The linux kernel brings `lo` up. So when `systemd-network` starts, there is nothing for it to do. However when you suspend, and unsuspend, `lo` will be `down`, and `systemd-networkd` tries to configure it, which will flush the addresses before configuring, making `lo` lose the `127.0.0.1` address.      However this might be a buggy part.   the `lo` interface isn't `down` when you unsuspend, I think `networkd` merely _thinks_ it is down and then flushes its config.  It's a bit of a weird edge case that we could classify as a bug perhaps?


Another way to fix this would be to have an explicit configuration for `loopback`, and make it a very high presedence. This will cause the loopback interface to always be correctly configured.  But I think explicitly _not_ managing the `lo` interface is probably better.

```
networks."00-loopback" = {  matchConfig.Name = "lo";   Address = "127.0.0.1"; };
```
