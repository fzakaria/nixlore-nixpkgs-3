From: "wadells" <wadells@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pulseaudio: Failed to open module module-x11-publish.so: module-x11-publish.so: cannot open shared object file: No such file or directory
Date: Sun, 27 Dec 2015 03:52:12 +0000
Message-ID: <11970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11970
X-GitHub-Login: wadells
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running nixos on channel nixos-unstable with gnome3 as my desktopManager and gdm as my login manager.

Here are the relevant bits of /etc/nixos/configuration.nix:

``` nix
{
  services.xserver = {
    enable = true;
    displayManager.gdm = { 
      enable = true;
      autoLogin.user = "walt";
      autoLogin.enable = false;
    };  
    desktopManager.gnome3.enable = true;
  };
}
```

Using gnome3 enables pulseaudio because of:

https://github.com/NixOS/nixpkgs/blob/db1086f3a17dc73232a11c408ca1c43cdf785dc6/nixos/modules/services/x11/desktop-managers/gnome3.nix#L97

Every time boot/login I see the following errors in systemd's journal:

```
Dec 27 03:33:21 nix pulseaudio[1010]: Failed to open module module-x11-publish.so: module-x11-publish.so: cannot open shared object file: No such file or directory
Dec 27 03:33:21 nix pulseaudio[1010]: Failed to open module "module-x11-publish".
```

Furthermore, if I log out and then back in (without rebooting the entire machine), I will see errors like the following in the journal:

```
Dec 27 03:34:34 nix pulseaudio[1561]: Daemon already running.
Dec 27 03:34:34 nix pulseaudio[1010]: Failed to open module module-x11-publish.so: module-x11-publish.so: cannot open shared object file: No such file or directory
Dec 27 03:34:34 nix pulseaudio[1010]: Failed to open module "module-x11-publish".
Dec 27 03:34:34 nix pulseaudio[1010]: Module "module-device-manager" should be loaded once at most. Refusing to load.
```

You can find these errors with a command like: `sudo journalctl -b -p err | grep pulse`

I have't observed any issues with sound, but I'm suspicious that pulseaudio isn't interacting properly with my x session.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11970
