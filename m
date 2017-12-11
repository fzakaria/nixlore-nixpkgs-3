From: "r-raymond" <r-raymond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xmonad is broken
Date: Mon, 11 Dec 2017 08:14:30 +0000
Message-ID: <25730.c350651240@nixpkgs.nixlore.dev>
In-Reply-To: <25730@nixpkgs.nixlore.dev>
References: <25730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25730#issuecomment-350651240
X-GitHub-Login: r-raymond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure. My config is

configuration.nix
```
  services.xserver = {
    enable = true;
    layout = "us";
    xkbOptions = "eurosign:e";
    #videoDrivers = [ "ati_unfree" ];  

    displayManager.sddm.enable = true;

    desktopManager = {
      #kde4.enable = true;
      #gnome3.enable = true;
      xterm.enable = false; 
      xfce.enable = true;
    };
    windowManager.xmonad = {
      enable = true;
      enableContribAndExtras = true;
    };
    windowManager.default = "xmonad";
  };
```

It did work before - in fact I'm using xmonad right now. I just can't recompile it anymore. Let's hope I figure this out before my binary breaks ^^
