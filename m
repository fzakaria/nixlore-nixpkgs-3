From: "mboyea" <mboyea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cursor is too tiny on HiDPI displays
Date: Tue, 02 Apr 2024 20:31:00 +0000
Message-ID: <34603.c2033038839@nixpkgs.nixlore.dev>
In-Reply-To: <34603@nixpkgs.nixlore.dev>
References: <34603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34603#issuecomment-2033038839
X-GitHub-Login: mboyea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default cursor is not scaled automatically on my high-dpi machine using xorg.
> OS: NixOS 23.11.20240320.f091af0 (Tapir) x86_64
> Resolution: 3840x2160
> DE: none+i3
> WM: i3

The solution was to add `services.xserver.upscaleDefaultCursor = true;` to my `etc/nixos/configuration.nix`. Altogether, the relevant portion of my config looks like:
```nix
  services.xserver.dpi = 220;
  services.xserver.upscaleDefaultCursor = true;
  environment.variables = {
    GDK_SCALE = "2.2";
    GDK_DPI_SCALE = "0.4";
    _JAVA_OPTIONS = "-Dsun.java2d.uiScale=2.2";
    QT_AUTO_SCREEN_SCALE_FACTOR = "1";
    XCURSOR_SIZE = "64";
  };
```
Now the cursor is the right size, but *only* after a user signs in - I think this is because the cursor is over-written by my display manager (login manager) lightdm. I can conclude that, if you use lightdm, the cursor will have to be configured separately using its settings (see https://mynixos.com/search?q=nix+option+lightdm+cursor for options).
