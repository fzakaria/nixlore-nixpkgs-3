From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium extension that uses native messaging does not work
Date: Thu, 16 Apr 2020 16:38:04 +0000
Message-ID: <85342.c614762899@nixpkgs.nixlore.dev>
In-Reply-To: <85342@nixpkgs.nixlore.dev>
References: <85342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85342#issuecomment-614762899
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this issue. I just tested in a vm using `nixos-rebuild build-vm` with this configuration:
```
{ config, pkgs, lib, ... }:

with lib;
{
  environment.systemPackages = (with pkgs; [ chromium  ]);

  programs.chromium = {
    enable = true;
    extensions = [
      "cimiefiiaegbelhefglklhhakcgmhkai" # Plasma integration
    ];
  };

  environment.etc."chromium/native-messaging-hosts/org.kde.plasma.browser_integration.json".source = "${pkgs.plasma-browser-integration}/etc/chromium/native-messaging-hosts/org.kde.plasma.browser_integration.json";

  users.users.danielrf = {
    isNormalUser = true;
    password = "changeme";
  };

  services.xserver.enable = true;
  services.xserver.desktopManager.plasma5.enable = true;
  services.xserver.displayManager.lightdm.enable = true;

  virtualisation.memorySize = 2048;
  virtualisation.diskSize = 5000;
}
```

Are you using plasma5?
