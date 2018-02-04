From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate GNOME wayland support
Date: Sun, 04 Feb 2018 12:54:51 +0000
Message-ID: <32806.c362904748@nixpkgs.nixlore.dev>
In-Reply-To: <32806@nixpkgs.nixlore.dev>
References: <32806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32806#issuecomment-362904748
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want a better debuggability, you can create a simple configuration, for example:

```nix
{ pkgs, config, ... }:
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
  ];

  services.openssh.enable = true;
  hardware.pulseaudio.enable = false; # some x11-publish errors

  # add debugging symbols
  environment.enableDebugInfo = true;
  nixpkgs.config.packageOverrides = super: {
    gnome3 = super.gnome3 // {
      gdm = super.enableDebugging super.gnome3.gdm;
    };
  };

  services.xserver = {
    enable = true;
    layout = "cz";
    xkbVariant = "qwerty";

    desktopManager = {
      gnome3.enable = true;
    };

    displayManager = {
      gdm.enable = true;
      gdm.debug = true;
    };
  };

  users.extraUsers.j = {
    isNormalUser = true;
    uid = 1000;
    extraGroups = [ "wheel" "networkmanager" ];
    password = "";
    openssh.authorizedKeys.keys = ["ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQDYbOlZydfRRCGCT08wdtPcpfSrgxMc6weDx3NcWrnMpVgxnMs3HozzkaS/hbcZUocn7XbCOyaxEd1O8Fuaw4JXpUBcMetpPXkQC+bZHQ3YsZZyzVgCXFPRF88QQj0nR7YVE1AeAifjk3TCODstTxit868V1639/TVIi5y5fC0/VbYG2Lt4AadNH67bRv8YiO3iTsHQoZPKD1nxA7yANHCuw38bGTHRhsxeVD+72ThbsYSZeA9dBrzACpEdnwyXclaoyIOnKdN224tu4+4ytgH/vH/uoUfL8SmzzIDvwZ4Ba2yHhZHs5iwsVjTvLe7jjE6I1u8qY7X8ofnanfNcsmz/ jtojnar@kaiser"];
  };

  systemd.coredump.enable = true;
  virtualisation.memorySize = 1024;
}
```

Then you can run `nixos-rebuild build-vm -I nixpkgs=$HOME/Projects/nixpkgs -I nixos-config=gdm-test.nix --show-trace` to build a virtual machine and `env QEMU_NET_OPTS="hostfwd=tcp::2222-:22" ./result/bin/run-*-vm` to start it.

Then you can run `ssh -p 2222 j@localhost` to connect to the machine’s SSH, where you can execute `journalctl -xafb` to see the log.

It is also nice to add `NoHostAuthenticationForLocalhost yes` to your `~/.ssh/config` to be able to log in with different local computers without having to clean `~/.ssh/known_hosts`.
