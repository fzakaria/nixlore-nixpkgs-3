From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localectl fails to find x11 keyboard definitions
Date: Tue, 04 Sep 2018 04:31:53 +0000
Message-ID: <19629.c418238130@nixpkgs.nixlore.dev>
In-Reply-To: <19629@nixpkgs.nixlore.dev>
References: <19629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19629#issuecomment-418238130
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@imuli thanks for the tip. 
I got bitten by that once again when trying to use `localectl list-x11-keymap-layouts` and set `services.xserver.exportConfiguration = true;` which solved it. What about changing the defaullt ?

Note, enabling it gave a warning:
```
sudo nixos-rebuild -I nixos-config=/home/teto/dotfiles/nixpkgs/configuration-lenovo.nix -I nixpkgs=/home/teto/nixpkgs switch                                                                                                                            
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/8yinyj4m1qv898lh7bgqzpgkislv4kpz-etc-unnamed-10.3.drv
  /nix/store/cghhm24kp87qydfm08wj6y7nqakhzbc2-etc.drv
  /nix/store/waqh5nn31ym6k74ci4wx97vfdbsnawkl-nixos-system-jedha-18.09.git.baa158d.drv
building '/nix/store/8yinyj4m1qv898lh7bgqzpgkislv4kpz-etc-unnamed-10.3.drv'...
building '/nix/store/cghhm24kp87qydfm08wj6y7nqakhzbc2-etc.drv'...
building '/nix/store/waqh5nn31ym6k74ci4wx97vfdbsnawkl-nixos-system-jedha-18.09.git.baa158d.drv'...
activating the configuration...
setting up /etc...
reloading user units for teto...
Linux jedha 4.14.24 #1-NixOS SMP Thu Jan 1 00:00:01 UTC 1970 x86_64 GNU/Linux
 13:28:45  actif 1 jour  2:40,  0 utilisateur,  charge moyenne : 0,56, 0,58, 1,02
^a pour editer la commande courante
Failed to connect to bus: No such file or directory
setting up tmpfiles

```
