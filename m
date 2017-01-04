From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cik_cp: Failed to load firmware "radeon/KABINI_pfp.bin"
Date: Wed, 04 Jan 2017 14:32:05 +0000
Message-ID: <17790.c270383699@nixpkgs.nixlore.dev>
In-Reply-To: <17790@nixpkgs.nixlore.dev>
References: <17790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17790#issuecomment-270383699
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I'm going to close this issue in the meantime.

Here are what are likely the relevant parts of my config if you want to try again!

```nix
{
  nixpkgs.config.allowUnfree = true;

  hardware = {
    enableAllFirmware = true;
    opengl.driSupport32Bit = true;
  };

  services.xserver = {
    desktopManager.xfce.enable = true;
    displayManager.lightdm.enable = true;
    enable = true;
    layout = "dvorak";
    videoDrivers = [ "ati_unfree" ];
  };

  # The NixOS release to be compatible with for stateful data such as databases.
  system.stateVersion = "16.09";
}
```
