From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddcci-driver: init at 0.3.2
Date: Mon, 24 Jun 2019 11:41:52 +0000
Message-ID: <61387.c504973959@nixpkgs.nixlore.dev>
In-Reply-To: <61387@nixpkgs.nixlore.dev>
References: <61387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61387#issuecomment-504973959
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, of course, I'm using it daily through `acpilight`. Note that I rarely disconnect or reconnect the monitor so I'm not sure if hot-plugging is fail-proof.

Following is the configuration I'm using currently:
``` nix
  boot.kernelModules = [
    "i2c-dev" # For ddcutil
    "ddcci"
    "ddcci-backlight"
  ];

  users.groups = {
    backlight = { };
    i2c = { }; # For ddcutil
  };

  boot.extraModulePackages = [ pkgs.linuxPackages.ddcci-driver ];

  services.udev.packages = with pkgs; [
    ddcutil
    acpilight
  ];
```

My setup is Linux 4.19.47 with a Benq GW2765 connected over a DVI to HDMI adpater and the Intel i915 driver.
