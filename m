From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkmanagerapplet doesn't find icons as user package
Date: Thu, 03 Aug 2023 16:43:25 +0000
Message-ID: <32730.c1664306856@nixpkgs.nixlore.dev>
In-Reply-To: <32730@nixpkgs.nixlore.dev>
References: <32730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32730#issuecomment-1664306856
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case someone stumbles upon this apparently perpetual issue: I use Home Manager's `service.network-manager-applet` and Waybar. Problem was identical under both Sway and Hyprland, installing the package via `home.packages` only got rid of the `failed to load` errors but the icons were still (partially) borked. 

What ultimately worked is:
```
  gtk.iconTheme = {
    package = pkgs.gnome.adwaita-icon-theme;
    name = "adwaita-icon-theme";
  };
```

Though the wifi icon doesn't look very modern, at least it's there. No need for anything else but `service.network-manager-applet` and this in your HM configuration (as far as I can tell).
