From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM KDE Plasma 5 theme
Date: Fri, 31 Mar 2017 14:41:56 +0000
Message-ID: <24436.c290731122@nixpkgs.nixlore.dev>
In-Reply-To: <24436@nixpkgs.nixlore.dev>
References: <24436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24436#issuecomment-290731122
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per [`nixos/modules/services/x11/desktop-managers/plasma5.nix`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/desktop-managers/plasma5.nix#L211), setting
```.nix
{
  services.xserver.displayManager.sddm.package = pkgs.sddmPlasma5;
}
```
in your `/etc/nixos/configuration.nix` will do it. The Plasma 5 theme has many dependencies, so do not be alarmed if this requires you to download many new packages.
