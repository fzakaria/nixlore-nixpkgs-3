From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add uim: A multilingual input method framework.
Date: Wed, 24 Sep 2014 14:26:49 +0000
Message-ID: <2450.c56677528@nixpkgs.nixlore.dev>
In-Reply-To: <2450@nixpkgs.nixlore.dev>
References: <2450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2450#issuecomment-56677528
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c Now I confirmed that the uim package in current (24 Sep, 0bc83f656a06188b2c02d86674b8c3a1d69856d2) NixPkgs works with GTK+ 2, GTK+ 3, and Qt 4.
I did `build-vm` with the following configuration.nix

```
{ config, pkgs, ... }:

{
  imports =
    [
      /etc/nixos/hardware-configuration.nix
    ];

  nixpkgs.config.allowUnfree = true;

  users.extraUsers.taku0 = {
    createHome = true;
    home = "/home/taku0";
    description = "taku0";
    extraGroups = [ "wheel" ];
    isSystemUser = false;
    useDefaultShell = true;
    password = "a";
  };

  i18n = {
    defaultLocale = "ja_JP.UTF-8";
  };

  services.openssh.enable = true;

  services.xserver.enable = true;
  services.xserver.layout = "jp";
  services.xserver.xkbOptions = "";

  services.xserver.desktopManager.xfce.enable = true;

  time.timeZone = "Asia/Tokyo";
  fonts.enableCoreFonts = true;

  uim.enable = true;
}
```

Steps:
1. Open `uim-pref-gtk`, `uim-pref-gtk3`, or `uim-pref-qt4`.
2. Switch to `SKK 辞書` (`SKK dictionaries`) tab.
3. Focus some input field.
4. Press Shift+Space.
5. Input some text into input field.
