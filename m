From: "BenjaminLudwigSAP" <BenjaminLudwigSAP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-vm-tools doesn't enable display autoscaling on Wayland
Date: Mon, 12 Oct 2020 15:55:13 +0000
Message-ID: <45751.c707203763@nixpkgs.nixlore.dev>
In-Reply-To: <45751@nixpkgs.nixlore.dev>
References: <45751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45751#issuecomment-707203763
X-GitHub-Login: BenjaminLudwigSAP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing the same issue with NixOS vmware guest running Gnome 3 under Wayland. I can reproduce what @cawilliamson described:
```
[user@nix:~]$ vmware-user-suid-wrapper 
vmware-user: could not open /proc/fs/vmblock/dev
vmware-user: could not open uinput device

[user@nix:~]$ 
(vmware-user:1910): Gtk-WARNING **: 17:54:09.699: gtk_disable_setlocale() must be called before gtk_init()
```

- In comparison: My Ubuntu vmware guest runs Gnome under Wayland and doesn't have any problem scaling the screen (as long as `libgtkmm3` is installed, which was a problem earlier. But I can see that it is in the closure of the nix `open-vm-tools` package).
- I can confirm that it is an issue with Wayland: When I start Gnome with X.org the display resizes correctly. (But then the mouse stops working for some reason)

@peterhoeg I was told on the IRC to ping you since you have worked on this NixOS module.
