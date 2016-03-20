From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx input method do not work on unstable and 16.03
Date: Sun, 20 Mar 2016 10:42:28 +0000
Message-ID: <14019.c198893459@nixpkgs.nixlore.dev>
In-Reply-To: <14019@nixpkgs.nixlore.dev>
References: <14019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14019#issuecomment-198893459
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  i18n = {
    # consoleFont = "Lat2-Terminus16";
    consoleKeyMap = "us";
    defaultLocale = "en_US.UTF-8";
    inputMethod = {
      enabled = "fcitx" ; 
      fcitx.engines = with pkgs.fcitx-engines; [ chewing ] ; 
    } ; 
  };
   environment.systemPackages = with pkgs; [
     wget
     vim
     gnome3.gedit
     terminator
   ];

  services.xserver = {
    enable = true;
    displayManager.kdm.enable = true ; 
    desktopManager.kde4.enable = true ; 
  } ; 

  users.extraUsers.sys9mm = {
    isNormalUser = true;
    home = "/home/sys9mm" ; 
    extraGroups = [ "wheel" "networkmanager" ] ;
  };

  # The NixOS release to be compatible with for stateful data such as databases.
  system.stateVersion = "15.09";
}
```

Above is the configuration that reproduce the problem.
steps:
1. rm -rf /home/sys9mm
2. mkdir /home/sys9mm ; chown sys9mm:users -R /home/sys9mm
2. login with kde4 desktop environment
3. open fcitx-config-gtk3 and add chewing to input method list
4. open konsole and gedit, then I can find that fcitx only works in konsole, but not gedit.

Thank you
