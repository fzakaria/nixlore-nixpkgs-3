From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant starts before wlan interface is ready
Date: Wed, 09 Mar 2016 19:32:49 +0000
Message-ID: <13136.c194469216@nixpkgs.nixlore.dev>
In-Reply-To: <13136@nixpkgs.nixlore.dev>
References: <13136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13136#issuecomment-194469216
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin looks like it's broken again on nixos-unstable, even with the changes from that commit. 

```
~/nixos (master↑) sudo systemctl show wpa_supplicant | grep network
WantedBy=network.target
Before=shutdown.target network.target
After=sysinit.target network-interfaces.target systemd-journald.socket system.slice basic.target
```
