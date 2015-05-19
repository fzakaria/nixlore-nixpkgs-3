From: "purefn" <purefn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager VPN support isn't working
Date: Tue, 19 May 2015 23:49:47 +0000
Message-ID: <7908.c103699390@nixpkgs.nixlore.dev>
In-Reply-To: <7908@nixpkgs.nixlore.dev>
References: <7908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7908#issuecomment-103699390
X-GitHub-Login: purefn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My networking config is

```
  environment.systemPackages = with pkgs; [
    gnome3.networkmanagerapplet
    gnome3.networkmanager_openconnect
    gnome3.networkmanager_openvpn
  ];

  networking = {
    hostName = "tealc"; # Define your hostname.
    extraHosts = ''
      192.168.0.10 ronin
      192.168.0.4 tealc
      68.3.236.160 habitat
    '';
    networkmanager.enable = true;
  };
```

It was working fine before the update. Maybe try using networkmanager on a system without GNOME?
