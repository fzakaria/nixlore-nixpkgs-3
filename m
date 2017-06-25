From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome 3 touchscreen issue: touch events crash Gnome session
Date: Sun, 25 Jun 2017 13:36:29 +0000
Message-ID: <25968.c310903039@nixpkgs.nixlore.dev>
In-Reply-To: <25968@nixpkgs.nixlore.dev>
References: <25968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25968#issuecomment-310903039
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be reproduced in a VM without adding GNOME to your system:
```
$ cat > config.nix <<EOF
{ pkgs, config, lib, ... }:
{
  users.users.bob = {
    isNormalUser = true;
    password = "a";
  };
  services.xserver.enable = true;
  services.xserver.desktopManager.gnome3.enable = true;
  services.xserver.displayManager.gdm.enable = true;
}
EOF
$ nixos-rebuild build-vm -I nixos-config=config.nix
$ sudo setfacl -m u:$USER:rw /dev/bus/usb/001/004 # replace as appropriate with path to your touchscreen
$ ./result/bin/run-nixos-vm -usbdevice host:001.004 -m 4G # again replace
```
From there I managed to get [a coredump](https://sphalerite.org/gnome-coredump) which could be helpful for further debugging.
