From: "cyraxjoe" <cyraxjoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome 3 touchscreen issue: touch events crash Gnome session
Date: Tue, 29 Aug 2017 05:20:38 +0000
Message-ID: <25968.c325558053@nixpkgs.nixlore.dev>
In-Reply-To: <25968@nixpkgs.nixlore.dev>
References: <25968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25968#issuecomment-325558053
X-GitHub-Login: cyraxjoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that gnome3 is built against caribou, if caribou gets installed then the segfault no longer happens.

```
{ pkgs, config, lib, ... }:
{
  users.users.bob = {
    isNormalUser = true;
    password = "a";
  };
  environment.systemPackages = with pkgs; [
   gnome3.caribou
  ];
  services.openssh.enable = true;
  services.xserver.enable = true;
  services.xserver.desktopManager.gnome3.enable = true;
  services.xserver.displayManager.gdm.enable = true;
}

```
