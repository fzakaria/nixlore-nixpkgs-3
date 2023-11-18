From: "Hubro" <Hubro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing: remote devices lost on reboot
Date: Sat, 18 Nov 2023 09:32:17 +0000
Message-ID: <63662.c1817456708@nixpkgs.nixlore.dev>
In-Reply-To: <63662@nixpkgs.nixlore.dev>
References: <63662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63662#issuecomment-1817456708
X-GitHub-Login: Hubro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having this exact issue. Every time I reboot, all my shared folders are lost. When I open the syncthing UI I'm greeted with a bunch of popups informing me that my remote machine wants to share folders with me.

This is my NixOS config:
```nix
syncthing = {
  enable = true;
  user = "tomas";
  dataDir = "/home/tomas/syncthing";
  configDir = "/home/tomas/.config/syncthing";
  overrideDevices = true;
  settings = {
    devices = {
      "<retracted>" = {
        id = "<retracted>";
        addresses = [ "<retracted>" ];
      };
    };
  };
};
```
Is it intentional that if I override devices I also have to override folders, or is this a bug?
