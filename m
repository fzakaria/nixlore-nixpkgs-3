From: "djvdorp" <djvdorp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Exec format error when trying to switch NixOS (16.09) architecture
Date: Thu, 13 Oct 2016 19:34:07 +0000
Message-ID: <19471.c253615241@nixpkgs.nixlore.dev>
In-Reply-To: <19471@nixpkgs.nixlore.dev>
References: <19471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19471#issuecomment-253615241
X-GitHub-Login: djvdorp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat thank you for your input and suggestion, I have just tried this out and it does indeed blow in a later stage:

```
nixos-rebuild boot --no-build-nix --show-trace (which is equivalent to nixos-rebuild --fast)

root@nc110> nixos-rebuild switch --no-build-nix --show-trace                                                                                                /home/daniel
/nix/store/wrnaqa0r2znx9vfnam843bgssar3ilzy-nixos-rebuild/bin/nixos-rebuild: line 318: /nix/store/28wl3f34vfjpw0y5809bgr6382wqdscf-bash-4.3-p48/bin/bash: cannot execute binary file: Exec format error
building the system configuration...
[..]
these paths will be fetched (37.02 MiB download, 183.15 MiB unpacked):
  /nix/store/207fl2bc6n07lkqa35j4lclwrhwyci5y-zsh-5.2
  /nix/store/fpk8qvy8adjz0ydmcl6xg2b4qjd91362-NetworkManager-pptp-gnome-1.2.4
  /nix/store/g3dgg5bjkjs3mwnkkmlm4dm64z8iyzfn-NetworkManager-vpnc-gnome-1.2.4
  /nix/store/g5bz1qkxsrl2i5g6gw8m2jlkd9i0qpw1-NetworkManager-openvpn-gnome-1.2.6
  /nix/store/imrzrmgzwnav7sa7sa7zbrc1cyhnkwa9-vlc-2.2.4
  /nix/store/phc5w5hal2zgp26lshm6p37qxndjm39a-NetworkManager-l2tp-gnome-1.2.4
  /nix/store/vzzhlwfa3k6vsc7c2hcq4wv7isyk937s-midori-0.5.11
  /nix/store/wgr857irq27jv76nslfrwmvsmmpiyj24-webkitgtk-2.12.5
building path(s) ‘/nix/store/mrp2xn1djpjig6rwmd1ban7rh8crqzp7-NetworkManager.conf’
error: a ‘x86_64-linux’ is required to build ‘/nix/store/7g1ag9x6b88k84p8p4d7fpwb5ipch16h-NetworkManager.conf.drv’, but I am a ‘i686-linux’
```

At this point I am starting to be convinced that my only remaining option is going to be to  just boot from a 64-bit ISO and run nixos-install, but I am thinking about how to do that without losing my configuration and homedirs (it is quite a while ago I did the initial nixos-install for this computer). 

I was quite convinced this could/should be possible and would still be highly interested if there is any chance to make it work (mainly out of curiosity and for the science of it).
