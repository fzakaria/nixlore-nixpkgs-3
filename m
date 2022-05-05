From: "nioncode" <nioncode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evolution doesn't work
Date: Thu, 05 May 2022 13:30:08 +0000
Message-ID: <12756.c1118553971@nixpkgs.nixlore.dev>
In-Reply-To: <12756@nixpkgs.nixlore.dev>
References: <12756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12756#issuecomment-1118553971
X-GitHub-Login: nioncode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running nixos, but cannot get evolution to work. I'm not running gnome (but just lightdm+i3).

To successfully run evolution, I had to set the following in my `configuration.nix`:
```
  programs.dconf.enable = true;
  services.gnome.evolution-data-server.enable = true;
  services.gnome.gnome-settings-daemon.enable = true;
  programs.evolution.enable = true;
```

It would be great if just doing `programs.evolution.enable = true;` pulls in the required dependencies.
