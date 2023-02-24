From: "GrabbenD" <GrabbenD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incredibly ugly font rendering in NixOS when anti-aliasing is disabled
Date: Fri, 24 Feb 2023 08:49:51 +0000
Message-ID: <30085.c1443187032@nixpkgs.nixlore.dev>
In-Reply-To: <30085@nixpkgs.nixlore.dev>
References: <30085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30085#issuecomment-1443187032
X-GitHub-Login: GrabbenD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's what I discovered with my ultrawide 3840x1600 monitor:
* `hardware.video.hidpi.enable = true;` makes fonts pixelated on unstable branch  (upcoming 23.xx release), this can be fixed with: `fonts.fontconfig.antialias = true`
* To fix blurry fonts with `fonts.fontconfig.antialias = true` I had to use `fonts.fontconfig.hinting.enable = true`
* `fonts.fontconfig.subpixel.rgba = "rgb";` gives my fonts the right height

In summary this works extremely well on my end:
```
# .nix
nixpkgs.config.allowUnfree = true;
services.xserver.videoDrivers = [ "nvidia" ]; # Wayland
hardware.opengl.enable = true;

# Ultrawide 4K Monitor
hardware.video.hidpi.enable = false; # Breaks TTY font size & antialiasing

# Styling
fonts = {
  fonts = with pkgs; [
    noto-fonts
    noto-fonts-emoji
  ];

  fontconfig = {
    # Fixes pixelation
    antialias = true;

    # Fixes antialiasing blur
    hinting = {
      enable = true;
      style = "hintfull"; # no difference
      autohint = true; # no difference
    };

    subpixel = {
      # Makes it bolder
      rgba = "rgb";
      lcdfilter = "default"; # no difference
    };
  };
};
```
(hinting.style, hinting.autohint & subpixel.lcdfilter didn't make any difference with noto fonts on my end).
