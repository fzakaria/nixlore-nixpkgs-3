From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Network bridge setup fails on boot
Date: Fri, 10 Sep 2021 03:21:17 +0000
Message-ID: <30225.c916600303@nixpkgs.nixlore.dev>
In-Reply-To: <30225@nixpkgs.nixlore.dev>
References: <30225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30225#issuecomment-916600303
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A similar issue crops up when using networkd. `networkctl reconfigure wlan0` gets wlan on the bridge once hostapd is running.

In this variant, I was not able to work around it by removing `wlan0` from the bridge config and adding `bridge=br0` to `services.hostapd.extraConfig`, since something (presumably networkd although the log is only attributed `kernel`) renames the hostapd-created interface to `br0_`. I wasn't able to work around this by adding 
```
systemd.network.br0.extraConfig = ''
  [Unit]
  Before=hostapd.service
'';
```
either, since systemd only knows when the process execs, not when the interface is configured in AP mode.

The upstream issue for this is https://github.com/systemd/systemd/issues/936 , however I feel like what is needed is a version of hostapd that knows how to report when it's ready maybe using sd_notify etc.
