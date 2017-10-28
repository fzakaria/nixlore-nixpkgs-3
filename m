From: "jnugh" <jnugh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch/test issue with GNOME
Date: Sat, 28 Oct 2017 12:40:20 +0000
Message-ID: <21439.c340188080@nixpkgs.nixlore.dev>
In-Reply-To: <21439@nixpkgs.nixlore.dev>
References: <21439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21439#issuecomment-340188080
X-GitHub-Login: jnugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once I remove
```
systemd.services.display-manager.conflicts = [ "getty@tty1.service" ];
```
from [nixos/modules/services/x11/display-managers/gdm.nix](https://github.com/NixOS/nixpkgs/blob/release-17.09/nixos/modules/services/x11/display-managers/gdm.nix#L128)

I can do a `nixos-rebuild test` or `switch` just fine. I have no idea why `getty@tty1.service` and `gdm` are conflicting. But whenever `getty` or `gdm` is started the other one is being stopped + for some reason `getty` is being started after `nixos-rebuild`.
