From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keyboard layout defaults to QWERTY in display managers
Date: Sun, 08 Apr 2018 17:29:27 +0000
Message-ID: <38481.c379567164@nixpkgs.nixlore.dev>
In-Reply-To: <38481@nixpkgs.nixlore.dev>
References: <38481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38481#issuecomment-379567164
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cx405 I used the following configuration, built with `nixos-rebuild build-vm -I nixpkgs=$HOME/Projects/nixpkgs -I nixos-config=gdm-test.nix` on nixpkgs 56fb68d.

```nix
{ pkgs, config, ... }: {
  services.xserver = {
    enable = true;
    layout = "cz";
    xkbVariant = "qwerty";

    displayManager.sddm.enable = true;
    desktopManager.xterm.enable = true;
  };

  users.extraUsers.j = {
    isNormalUser = true;
    uid = 1000;
    extraGroups = [ "wheel" "networkmanager" ];
    password = "py2";
  };

  virtualisation.memorySize = 2048;
  virtualisation.diskSize = 2048;
}
```
