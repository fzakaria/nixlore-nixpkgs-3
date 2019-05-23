From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodi blanks display after a few minutes idle
Date: Thu, 23 May 2019 15:02:40 +0000
Message-ID: <61719.c495257166@nixpkgs.nixlore.dev>
In-Reply-To: <61719@nixpkgs.nixlore.dev>
References: <61719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61719#issuecomment-495257166
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Funny enough it does not only work (controller) but I could even kick out all xboxdrv code, which I tested after I wrote this bug report so the removal did not cause that problem just to be clear.

The desktop environment is xserver or do you mean the desktop manager? that would be kodi that should be the relevant parts of the config:
```
  environment.systemPackages = with pkgs; [
      nmap python3 youtube-dl libvdpau-va-gl vaapiVdpau glxinfo
      vdpauinfo certbot openssl retroarch kodiPlugins.advanced-launcher
      kodiPlugins.pdfreader zsnes dmidecode nixops
  ];

  # Enable the X11 windowing system.
  services.xserver = {
    enable = true;
    layout = "dvorak";
    xkbOptions = "eurosign:e";
    displayManager.lightdm.autoLogin = {
      user = "my-user";
      enable = true;
    };
    desktopManager.default = "kodi";
    desktopManager.kodi.enable = true;
  };  

  services.logind.extraConfig = "IdleAction=ignore";
  nixpkgs.config.KodiPlugin = {
    advanced-launcher = true;
    enablePeripheralJoystick = true;
    # enableControllers = true; # might not be needed  
  };

  nixpkgs.config = {
    kodi = {
      enableJoystick = true;
    };
  };

  hardware.opengl.enable = true;
  hardware.opengl.extraPackages = [ pkgs.libvdpau-va-gl pkgs.vaapiVdpau pkgs.vaapiIntel];
 
```
