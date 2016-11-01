From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bumblebee gives an error on ThinkPad - DRM interface version 1.4: Permission denied
Date: Tue, 01 Nov 2016 08:09:12 +0000
Message-ID: <20009.c257510126@nixpkgs.nixlore.dev>
In-Reply-To: <20009@nixpkgs.nixlore.dev>
References: <20009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20009#issuecomment-257510126
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this help?
Add the following to your `/etc/nixos/configuration.nix` under `nixpkgs.config` section:

``` nix
packageOverrides = pkgs: rec {
  bumblebee = pkgs.bumblebee.override {
    extraNvidiaDeviceOptions = ''
EndSection # close option section

Section "Screen"
  Identifier "Default Screen"
  Device "DiscreteNvidia"

# our section is closed later
    '';
  };
};
```

Do `nixos-rebuild switch`. Check if your `xorg.conf.nvidia` is correct:

``` bash
cat $(dirname $(readlink -f $(which bumblebeed)))/../etc/bumblebee/xorg.conf.nvidia
```
