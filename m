From: "setaphyte" <setaphyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDM starts slowly when noto-fonts-cjk is installed
Date: Wed, 27 Jan 2016 23:32:40 +0000
Message-ID: <12648.c175910686@nixpkgs.nixlore.dev>
In-Reply-To: <12648@nixpkgs.nixlore.dev>
References: <12648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12648#issuecomment-175910686
X-GitHub-Login: setaphyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried testing this configuration and the issue still occurs:

```
{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
  ];

  # Use the gummiboot efi boot loader.
  boot.loader.gummiboot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  fonts.fonts = [ pkgs.noto-fonts-cjk ];

  system.stateVersion = "16.03";

  services.xserver = {
    enable = true;
    desktopManager.gnome3.enable = true;
    displayManager.gdm.enable = true;
  };
}
```

If I remove the "fonts" line, GDM works fine.
