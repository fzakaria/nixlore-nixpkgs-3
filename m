From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.networkmanager_strongswan does not work with NetworkManager
Date: Thu, 12 Oct 2017 03:15:05 +0000
Message-ID: <29873.c336009013@nixpkgs.nixlore.dev>
In-Reply-To: <29873@nixpkgs.nixlore.dev>
References: <29873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29873#issuecomment-336009013
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wucke13 you could try overriding that file explicitly with `environment.etc`, like

```
{ config, lib, pkgs, ... }:

let
  strongswan = pkgs.strongswan.overrideAttrs (attrs: {
    buildInputs = attrs.buildInputs ++ [ pkgs.networkmanager ];
    configureFlags = attrs.configureFlags ++ [ "--enable-nm" ];
  });

  networkmanager_strongswan = pkgs.networkmanager_strongswan.overrideAttrs (attrs: {
    buildInputs = attrs.buildInputs ++ [ strongswan ];
    configureFlags = [ "--with-charon=${strongswan}/libexec/ipsec/charon-nm" ];
  });

in {
  networking.networkmanager = {
    enable = true;
    packages =  [ networkmanager_strongswan ];
  };

  environment.etc."/NetworkManager/VPN/nm-strongswan-service.name" = {
    source = "${networkmanager_strongswan}/lib/NetworkManager/VPN/nm-strongswan-service.name";
  };

  # ... other configuration.nix
}
```
