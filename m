From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add mutter nvidiga eglstream support
Date: Sat, 18 May 2019 02:06:19 +0000
Message-ID: <60100.c493640450@nixpkgs.nixlore.dev>
In-Reply-To: <60100@nixpkgs.nixlore.dev>
References: <60100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60100#issuecomment-493640450
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's this assertion in nixos
```nix
 {
    assertion = with config.services.xserver.displayManager; gdm.enable -> !gdm.wayland;
    message = "NVIDIA drivers don't support wayland, set services.xserver.displayManager.gdm.wayland=false";
}
```

But upstream disables wayland with a udev rule when using a proprietary nvidia driver. 
see https://gitlab.gnome.org/GNOME/gdm/commit/5cd78602d3d4c8355869151875fc317e8bcd5f08 and this should have opt-in behavior in nixos. (opt in to enable that is)

~We should probably respect what upstream is doing in this pr, but to test you can just disable wayland for gdm.~
