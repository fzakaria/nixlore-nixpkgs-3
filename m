From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: chrome remote desktop
Date: Sun, 21 Jan 2018 14:49:06 +0000
Message-ID: <34084.c359253763@nixpkgs.nixlore.dev>
In-Reply-To: <34084@nixpkgs.nixlore.dev>
References: <34084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34084#issuecomment-359253763
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4. You add a file somewhere in `nixos/modules` and then add the path to `module-list.nix`. Modules are just a way to extend your configuration – you could just as well paste their contents to your `configuration.nix` and then rebuild, so it can be rolled back just like any other configuration change. If you want to just try without rebuilding your system, you can save the configuration to a file and then run `nixos-rebuild build-vm -I nixpkgs=path-to-your-nixpkgs -I nixos-config=test-crd.nix`.

For example, I use something like the following for testing NixOS modules:

```nix
{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    gdb
    binutils # readelf
    rr
    file
    htop
    less
    dbus
    dfeet
    # Packages I want to test
    firefox
  ];

  nixpkgs.config.firefox.enableGnomeExtensions = true;
  services.gnome3.chrome-gnome-shell.enable = true;

  services.openssh.enable = true;

  services.xserver = {
    enable = true;
    layout = "cz";
    xkbVariant = "qwerty";

    desktopManager.gnome3 = {
      enable = true;
    };
};


  hardware.opengl.enable = true;

  users.extraUsers.u = {
    isNormalUser = true;
    uid = 1000;
    extraGroups = [ "wheel" "networkmanager" ];
    password = "";
    openssh.authorizedKeys.keys = ["mysshkey"];
  };

  systemd.coredump.enable = true;
  virtualisation.memorySize = 1024;
}
```
5. I also see `$out/usr/lib`, which should definitely be `$out/lib`.
