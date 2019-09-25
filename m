From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager fails to autoconnect on login
Date: Wed, 25 Sep 2019 01:14:29 +0000
Message-ID: <69368.c534808406@nixpkgs.nixlore.dev>
In-Reply-To: <69368@nixpkgs.nixlore.dev>
References: <69368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69368#issuecomment-534808406
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do 't have this issue with i3 and network manager connects automatically to known networks.
I use below config

```
    networking = {
      hostName = "nixos";
      networkmanager.enable = true; # enable network manager to start during boot
      nameservers = [ "8.8.8.8" "8.8.4.4" ];
      enableIPv6 = false;
      nat = {
        enable = true;
        internalInterfaces = ["ve-+"];
        externalInterface = "enp0s31f6"; # eth interface
      };
    };
``` 

as for GUI connectivity, I am using networkmanager-dmenu pkgs

Note: I didn't install NetworkManager as separate pkgs.
networkmanager is independent from Desktop/Window manager
