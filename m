From: "afreakk" <afreakk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nm-applet: not working in taffybar
Date: Thu, 24 Feb 2022 17:16:51 +0000
Message-ID: <43836.c1050077470@nixpkgs.nixlore.dev>
In-Reply-To: <43836@nixpkgs.nixlore.dev>
References: <43836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43836#issuecomment-1050077470
X-GitHub-Login: afreakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still dont get nm-applet icon in taffybar, even when importing all these workarounds:
```
{ config, lib, pkgs, ... }:
{
  # Workaround https://github.com/taffybar/taffybar/issues/403
  # 1. Causes GDK_PIXBUF_MODULE_FILE to be set in xsession.
  services.xserver.gdk-pixbuf.modulePackages = [ pkgs.librsvg ];
  # 2. Generates caches for install icons
  gtk.iconCache.enable = true;
  services.udev.packages = [ pkgs.gnome3.gnome-settings-daemon ];

  # https://github.com/NixOS/nixpkgs/issues/43836#issuecomment-419217138
  environment.systemPackages = with pkgs; [
    hicolor-icon-theme
    gnome-icon-theme
  ];
}
```
and the following in home.nix:
```
  services = {
    taffybar.enable = true;
    status-notifier-watcher.enable = true;
}
```
