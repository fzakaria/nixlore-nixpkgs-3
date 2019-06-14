From: "casidiablo" <casidiablo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Live media on Dell XPS 15 9570. 18.09 and 19.09pre won't boot. 17.09 boots but cannot start display manager.
Date: Fri, 14 Jun 2019 06:40:26 +0000
Message-ID: <56514.c501988572@nixpkgs.nixlore.dev>
In-Reply-To: <56514@nixpkgs.nixlore.dev>
References: <56514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56514#issuecomment-501988572
X-GitHub-Login: casidiablo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also had problems with the stable version of the USB boot. It worked with the unstable version.

I then had troubles making the display manager work with the nvidia drivers, but copying @tomvonclef configuration worked:

```nix
  # GPU
  #https://github.com/NixOS/nixpkgs/issues/24711#issuecomment-401630839
  # > 10000 FPS with glmark2
  hardware.nvidia = {
    modesetting.enable = true;
    optimus_prime = {
      enable = true;
      nvidiaBusId = "PCI:1:0:0";
      intelBusId = "PCI:0:2:0";
    };
  };
```
