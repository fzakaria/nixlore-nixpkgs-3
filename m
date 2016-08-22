From: "rdesfo" <rdesfo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-settings could not find the registry key file
Date: Mon, 22 Aug 2016 14:21:38 +0000
Message-ID: <17810.c241428220@nixpkgs.nixlore.dev>
In-Reply-To: <17810@nixpkgs.nixlore.dev>
References: <17810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17810#issuecomment-241428220
X-GitHub-Login: rdesfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought nvidiaOptimus option was just for disabling the nvidia card.

```
hardware.nvidiaOptimus.disable
Description:        Completely disable the NVIDIA graphics card and use the integrated graphics processor instead.
Default value:      false
```

Regarding bumblebee, I've added it to my configuration.

```
...
  hardware.bumblebee = { 
    enable = true;
    driver = "nvidia";
  };

  # Enable the X11 windowing system.
  services.xserver = {
    enable = true;
    layout = "us";

    videoDrivers = [ "intel" "nvidia" ];
    vaapiDrivers = [ pkgs.vaapiIntel pkgs.vaapiVdpau ];

    startGnuPGAgent = true;
  };
...
```
