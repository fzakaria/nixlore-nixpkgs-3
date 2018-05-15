From: "Semantimancer" <Semantimancer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Configuration not kept after reboot
Date: Tue, 15 May 2018 20:47:10 +0000
Message-ID: <40533.c389307940@nixpkgs.nixlore.dev>
In-Reply-To: <40533@nixpkgs.nixlore.dev>
References: <40533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40533#issuecomment-389307940
X-GitHub-Login: Semantimancer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of the folks over on the reddit thread think it might be a case of accidentally booting into a previous generation, or not having my boot partition set up correctly. I'm still looking into that, but here is that output, both before and after the rebuild.

Also included a listing from /nix/store, in case that would be helpful.

```
$ google-play-music-desktop-player
google-play-music-desktop-player: command not found

$ command -v google-music-player-desktop-player

$ ls /nix/store/ | grep google
8pm7rrkfa4ddvy3mg6jpgracfcsxdzi9-google-play-music-desktop-player-4.4.1
gj8srkdpkh6wwhzp7bywm009vbr6gk7n-google-play-music-desktop-player_4.4.1_amd64.deb.drv
z45kclrv56pzm3n28936d03sirh6ki97-google-play-music-desktop-player-4.4.1.drv

$ sudo nixos-rebuild switch 
[sudo] password for ben: 
building Nix...
building the system configuration...
activating the configuration...
setting up /etc...
setting up tmpfiles
reloading the following units: dbus.service
restarting the following units: polkit.service

$ command -v google-play-music-desktop-player 
/run/current-system/sw/bin/google-play-music-desktop-player

$ ls /nix/store/ | grep google
8pm7rrkfa4ddvy3mg6jpgracfcsxdzi9-google-play-music-desktop-player-4.4.1
gj8srkdpkh6wwhzp7bywm009vbr6gk7n-google-play-music-desktop-player_4.4.1_amd64.deb.drv
z45kclrv56pzm3n28936d03sirh6ki97-google-play-music-desktop-player-4.4.1.drv
```
