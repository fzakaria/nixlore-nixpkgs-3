From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing permission error
Date: Tue, 15 Jan 2019 00:09:41 +0000
Message-ID: <53932.c454212296@nixpkgs.nixlore.dev>
In-Reply-To: <53932@nixpkgs.nixlore.dev>
References: <53932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53932#issuecomment-454212296
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this. I tried in a clean environment with this configuration and syncthing gives no error.
```nix
 { config, pkgs, ...}:

{
  imports = [
    <nixpkgs/nixos/modules/virtualisation/qemu-vm.nix>
  ];

  networking.hostName = "vmhost";
 
  users.users.vm = {
    isNormalUser = true;
    password     = "vm";
    extraGroups  = [ "wheel" ];
  };

  services.xserver = {
    enable = true;
    desktopManager.xfce.enable = true;
  };

  environment.systemPackages = with pkgs; [ qutebrowser ];

  security.sudo = {
    enable = true;
    wheelNeedsPassword = false;
  };

  services.syncthing = {
    enable = true;
    openDefaultPorts = true;
    systemService = true;
    user    = "vm";
    group   = "wheel";
    dataDir = "/home/vm/syncthing";
  };
}
```
![screenshot](https://maxwell.ydns.eu/ipfs/QmPTXFmidveL1kjcUaHyyY1wJrmxbf2pVTLiosFgz8eABT)
