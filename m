From: "ylwghst" <ylwghst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser-bundle-bin 7.0.2 tabs crash
Date: Sat, 19 Aug 2017 19:25:03 +0000
Message-ID: <27759.c323542905@nixpkgs.nixlore.dev>
In-Reply-To: <27759@nixpkgs.nixlore.dev>
References: <27759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27759#issuecomment-323542905
X-GitHub-Login: ylwghst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know why is this happening but here are some detailed informations.
Just tell me what else I can provide you.

We actually have unusable browser. Anyway, If we want to use it we first need disable this feature.
If we should not set it default. We need fix it other way.

Whenever I install tor-browser package on fresh NixOS I always get unusable Tor Browser until I change browser.tabs.remote.autostart.2

## Steps:

1. Install NixOS
nixos-install

2. Run GDM + GNOME Shell 3.22.0 Session
$ systemctl start display-manager

3. Install tor-browser bundle package
$ nix-env -iA nixos.torbrowser

4. Run tor-browser
 $ tor-browser

5. Open www.google.com in new tab

6. Gah. Your tab just crashed.

Error log:  https://gist.github.com/ylwghst/056d7c760e37c345c3fdd3731c5c568b

Screenshot: https://i.imgur.com/3vh66HH.png

## System
$ uname -a
Linux nixOs 4.9.40 #1-NixOS SMP Thu Jul 27 22:08:24 UTC 2017 x86_64 GNU/Linux

$ lspci
https://gist.github.com/ylwghst/339205274c162a6e8243618fac775869

$ cat /proc/cpuinfo
https://gist.github.com/ylwghst/1ebb71c82ad30f548030d5e649471e15

## X Window System
  ```
services.xserver = {
      enable = true;
      videoDrivers = [ "nouveau" ];
      autorun = false;
      layout = "us";
  };

  services.xserver.desktopManager.gnome3.enable = true;
  services.xserver.displayManager.gdm.enable = true;
```
