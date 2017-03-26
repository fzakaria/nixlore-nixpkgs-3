From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm crash on unstable
Date: Sun, 26 Mar 2017 17:24:53 +0000
Message-ID: <24172.c289300252@nixpkgs.nixlore.dev>
In-Reply-To: <24172@nixpkgs.nixlore.dev>
References: <24172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24172#issuecomment-289300252
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin
```
  hardware.opengl.extraPackages = [ pkgs.vaapiIntel ];
  environment.gnome3.packageSet = pkgs.gnome3_22;

  services.xserver = {
    enable = true;
    exportConfiguration = true;
    layout = "de";
    videoDrivers = [ "intel" ];
    xkbOptions = "eurosign:e";
    modules = [ pkgs.xorg.xf86inputlibinput ];
    tty = null;
    display = null;
    deviceSection = ''
      Option "AccelMethod" "uxa"
    '';
    displayManager = {
      slim.enable = false;
      gdm.enable = true;
    };
    desktopManager.gnome3.enable = true;
  };
  users = {
    mutableUsers = false;
    extraUsers.groxxda = {
      isNormalUser = true;
      extraGroups = [ "video" ];
    };
    extraUsers.gdm.extraGroups = [ "gdm" ];
    extraGroups.gdm = {};
  };

  services.gnome3.gnome-user-share.enable = false;
  services.gnome3.seahorse.enable = false;
  services.gnome3.sushi.enable = false;
  services.gnome3.tracker.enable = false;
  services.telepathy.enable = false;
  services.packagekit.enable = pkgs.lib.mkForce false;
```

Note that the gnome3-gdm test  does not set `services.xserver.displayManager.slim.enable = false`
