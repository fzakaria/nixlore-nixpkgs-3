From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak SSL Certificate problem
Date: Sun, 22 Mar 2020 14:02:26 +0000
Message-ID: <82422.c602205327@nixpkgs.nixlore.dev>
In-Reply-To: <82422@nixpkgs.nixlore.dev>
References: <82422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82422#issuecomment-602205327
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have a simple sequence of commands I could try to reproduce this with?

I used `nixos-rebuild build-vm -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/d96bd3394b734487d1c3bfbac0e8f17465e03afe.tar.gz -I nixos-config=../flatpak-xterm.nix && env QEMU_NET_OPTS="hostfwd=tcp::2222-:22" ./result/bin/run-*-vm` with the following config to get as bare bones environment as possible:

```nix
{ pkgs, config, ... }: {
  environment.systemPackages = with pkgs; [
    strace
    gdb
  ];

  services.xserver = {
    enable = true;
    layout = "cz";
    xkbVariant = "qwerty";

    desktopManager.xterm.enable = true;
    displayManager.lightdm.enable = true;
  };


  xdg.portal.enable = true;
  services.openssh.enable = true;
  services.flatpak.enable = true;

  users.extraUsers.jtojnar = {
    isNormalUser = true;
    uid = 1000;
    extraGroups = [ "wheel" "networkmanager" ];
    password = "";
    openssh.authorizedKeys.keys = ["ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQDYbOlZydfRRCGCT08wdtPcpfSrgxMc6weDx3NcWrnMpVgxnMs3HozzkaS/hbcZUocn7XbCOyaxEd1O8Fuaw4JXpUBcMetpPXkQC+bZHQ3YsZZyzVgCXFPRF88QQj0nR7YVE1AeAifjk3TCODstTxit868V1639/TVIi5y5fC0/VbYG2Lt4AadNH67bRv8YiO3iTsHQoZPKD1nxA7yANHCuw38bGTHRhsxeVD+72ThbsYSZeA9dBrzACpEdnwyXclaoyIOnKdN224tu4+4ytgH/vH/uoUfL8SmzzIDvwZ4Ba2yHhZHs5iwsVjTvLe7jjE6I1u8qY7X8ofnanfNcsmz/ jtojnar@kaiser"];
  };

  environment.enableDebugInfo = true;
  virtualisation.memorySize = 2048;
}
```

And inside the VM:

```
flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
flatpak install flathub com.valvesoftware.Steam
flatpak run com.valvesoftware.Steam
```

But Steam started downloading just fine:

![Screenshot from 2020-03-22 14-55-50](https://user-images.githubusercontent.com/705123/77251338-1c85c880-6c4e-11ea-9d78-3d9b4b2ae544.png)
