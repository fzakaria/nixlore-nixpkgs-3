From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add mutter nvidiga eglstream support
Date: Fri, 17 May 2019 23:37:18 +0000
Message-ID: <60100.c493627504@nixpkgs.nixlore.dev>
In-Reply-To: <60100@nixpkgs.nixlore.dev>
References: <60100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60100#issuecomment-493627504
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this support gdm?

I wasn't able to do:
```nix
services.xserver.displayManager.gdm.enable = true;
services.xserver.displayManager.gdm.wayland = true;
services.xserver.desktopManager.gnome3.enable = true;
services.xserver.videoDrivers = [ "nvidia" ];
```

I get `- NVIDIA drivers don't support wayland, set services.xserver.displayManager.gdm.wayland=false`.

I also tried to run `mutter --wayland --nested` from the console (x11 was still running) and I got a "no display" error or something like that.
