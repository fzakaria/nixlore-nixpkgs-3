From: "kenogo" <kenogo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: owncloud-client and nextcloud-client prompt for password despite that the keyring is unlocked
Date: Wed, 05 Dec 2018 16:16:12 +0000
Message-ID: <38266.c444544209@nixpkgs.nixlore.dev>
In-Reply-To: <38266@nixpkgs.nixlore.dev>
References: <38266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38266#issuecomment-444544209
X-GitHub-Login: kenogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still doesn't work for me. Here are the relevant parts of my `/etx/nixos/configuration.nix`

```
{ config, pkgs, ... }:
let
  nextcloud-client-keyring = pkgs.nextcloud-client.override {
    withGnomeKeyring = true;
    libgnome-keyring = pkgs.gnome3.libgnome-keyring;
  };
in
{
  environment.systemPackages = with pkgs; [
    nextcloud-client-keyring
  ];
  services.xserver = {
    enable = true;
    layout = "de";
    windowManager.bspwm.enable = true;
    displayManager.sddm.enable = true;
  };
  security.pam.services.sddm.enableGnomeKeyring = true;
}
```

`ps aux | grep keyring` confirms that `gnome-keyring` is running.
