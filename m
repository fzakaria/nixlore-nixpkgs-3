From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.networkmanager_strongswan does not work with NetworkManager
Date: Sat, 14 Oct 2017 09:34:58 +0000
Message-ID: <29873.c336623437@nixpkgs.nixlore.dev>
In-Reply-To: <29873@nixpkgs.nixlore.dev>
References: <29873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29873#issuecomment-336623437
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since you can't override the module, you could try adding the overridden package to `nixpkgs.config.packageOverrides` so that it will be your custom version everywhere it is referred to:

```
{ config, lib, pkgs, ... }:

rec {
  networking.networkmanager = {
    enable = true;
    packages =  [ pkgs.networkmanager_strongswan ];
  };

  nixpkgs.config = {
    packageOverrides = pkgs: let
      strongswan = pkgs.strongswan.overrideAttrs (attrs: {
        buildInputs = attrs.buildInputs ++ [ pkgs.networkmanager ];
        configureFlags = attrs.configureFlags ++ [ "--enable-nm" ];
      });
    in {
      networkmanager_strongswan = pkgs.networkmanager_strongswan.overrideAttrs (attrs: {
        buildInputs = attrs.buildInputs ++ [ strongswan ];
        configureFlags = [ "--with-charon=${strongswan}/libexec/ipsec/charon-nm" ];
      });
    };
  };
  
  # ... other configuration.nix
}
```

I still can't test this but it seems like it might do the right thing:

```
% sudo nixos-rebuild boot
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/vj9kgbmydczr3djaj8dqzl3vmmzk3iyk-etc.drv
  /nix/store/8a69lgnak93hybvn9xxcx1vyrrxgkxfr-nixos-system-ayanami.maher.fyi-18.03.git.3fe7cddc30.drv
building path(s) ‘/nix/store/bn3z4hp1c5n1m60vvcwdf6x7814sv4kn-etc’
building path(s) ‘/nix/store/wgjwydci4ysy07jc671aqkfqkm55rgs8-nixos-system-ayanami.maher.fyi-18.03.git.3fe7cddc30’
sudo nixos-rebuild boot  15.73s user 1.38s system 75% cpu 22.547 total
% grep charon /nix/store/wgjwydci4ysy07jc671aqkfqkm55rgs8-nixos-system-ayanami.maher.fyi-18.03.git.3fe7cddc30/etc/NetworkManager/VPN/nm-strongswan-service.name
program=/nix/store/pir23kcvshwb5hgjrmva5b1lz4z3cizw-strongswan-5.6.0/libexec/ipsec/charon-nm
```
