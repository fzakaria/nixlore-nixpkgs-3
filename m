From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate GNOME wayland support
Date: Mon, 05 Feb 2018 13:40:54 +0000
Message-ID: <32806.c363087376@nixpkgs.nixlore.dev>
In-Reply-To: <32806@nixpkgs.nixlore.dev>
References: <32806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32806#issuecomment-363087376
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting some really weird behavior in vms. Tried reproduce manual startup from a VT, which seems to work if I use ZSH as a login shell, but not Bash which says that no schemas can be found.

After I got a manual session running I was able to login with GDM (you want to add `gnome3.gnome_session` to system packages so you won't have to look it up in the store). Now I'm somehow stuck in a working state where GDM logs in successfully on the first try even in  fresh VMs (ever after deleting the .qcow2 images). So yeah, weird.

To switch VTs in qemu you can use `ctrl-alt-2` to switch to the qemu console where you can use `sendkey ctrl-alt-f1` to switch VTs: [askubuntu answer](https://askubuntu.com/questions/54814/how-can-i-ctrl-alt-f-to-get-to-a-tty-in-a-qemu-session#54824)

I'm basically using the configuration.nix that @jtojnar posted, but installed `gnome-session` and couldn't use the `memory` thing, (`-m 1500` when running the VMs worked though): 
```nix
{ pkgs, config, ... }:
{
  environment.systemPackages = with pkgs; [
    gdb
    binutils # readelf
    rr
    file
    tree
    htop
    less
    dbus
    dfeet
    gnome3.gnome_session
  ];

  services.openssh.enable = true;
  hardware.pulseaudio.enable = false; # some x11-publish errors
  boot.cleanTmpDir = true;

  # add debugging symbols
  environment.enableDebugInfo = true;
  nixpkgs.config.packageOverrides = super: {
    gnome3 = super.gnome3 // {
      gdm = super.enableDebugging super.gnome3.gdm;
    };
  };

  i18n = {
    consoleFont = "Lat2-Terminus16";
    consoleUseXkbConfig = true;
    defaultLocale = "en_DK.UTF-8";
  };

  services.xserver = {
    enable = true;
    layout = "us";
    xkbVariant = "dvp";
    xkbOptions = "caps:swapescape,altwin:swap_lalt_lwin,lv3:ralt_switch";

    desktopManager = {
      gnome3.enable = true;
    };

    displayManager = {
      gdm.enable = true;
      gdm.autoLogin.enable = false;
      gdm.debug = true;
    };
  };

  users.extraUsers.hed = {
    isNormalUser = true;
    uid = 1000;
    extraGroups = [ "wheel" "networkmanager" ];
    password = "";
    openssh.authorizedKeys.keys = [
...
    ];
  };

  systemd.coredump.enable = true;
  # virtualisation.memorySize = 1024;
}
```
