From: "GRBurst" <GRBurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issues starting gnome-keyring outside MATE or GNOME
Date: Tue, 28 May 2019 13:26:34 +0000
Message-ID: <61539.c496515640@nixpkgs.nixlore.dev>
In-Reply-To: <61539@nixpkgs.nixlore.dev>
References: <61539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61539#issuecomment-496515640
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The related parts of my configuration are:

```nix
  service = {
    xserver = {
      displayManager = {
        lightdm = {
          enable = true;
          autoLogin = {
            enable = true;
            user = "user";
          };
        };
      };

      desktopManager = {
        xterm.enable = false;
        default = "none";
      };

      windowManager = {
        i3 = {
          enable = true;
          extraPackages = with pkgs; [ feh rofi i3status i3lock gnome3.gnome-keyring ];
          extraSessionCommands = ''
            xsetroot -bg black
            xsetroot -cursor_name left_ptr
            gnome-keyring-daemon --start -d --components=pkcs11,secrets,ssh # this is only workaround
          '';
        };
        default = "i3";
      };
    };

    gnome3 = {
      gnome-keyring.enable = true;
    };

  };



  security = {
    pam.services.login.enableGnomeKeyring = true;
  };
```
