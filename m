From: "Legogris" <Legogris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: displaylink / evdi still broken?
Date: Fri, 24 Jan 2020 06:54:05 +0000
Message-ID: <78403.c578013844@nixpkgs.nixlore.dev>
In-Reply-To: <78403@nixpkgs.nixlore.dev>
References: <78403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78403#issuecomment-578013844
X-GitHub-Login: Legogris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: Got it working with #77836 with `linuxPackes_latest` from `nixpkgs-unstable` (5.4.12) 
For anyone having issues I solved it with the following config changes to the above:

```
let
  nixpkgsMyStable = import (builtins.fetchTarball {
    url =  https://github.com/sjau/nixpkgs/archive/8598715e7ff66b0a30ceb42343d5097a19a90b57.tar.gz;
    sha256 = "1asizibf9rxyl23yk6jf1nqcick373m0cgxabxp1jja575vjixn3";
  }) {
    config.allowUnfree = true;
  };

boot.kernelPackages = nixpkgsMyStable.pkgs.linuxPackages_latest;

nixpkgs.config.packageOverrides = {};

services.xserver.videoDrivers = [ "displaylink" "modesetting" ];
```

In order for display to be usable and findable by `xrandr`, I need to run:
```
xrandr --setprovideroutputsource 1 0
```
Just adding the above line to `~/.xprofile` does the trick .
