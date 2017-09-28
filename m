From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.networkmanager_strongswan does not work with NetworkManager
Date: Thu, 28 Sep 2017 23:29:50 +0000
Message-ID: <29873.c332990993@nixpkgs.nixlore.dev>
In-Reply-To: <29873@nixpkgs.nixlore.dev>
References: <29873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29873#issuecomment-332990993
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it looks like the `strongswan` package should have an optional argument like `enableNetworkManager`.

This command seems to do the right thing:
```
nix-build --expr 'with import <nixpkgs> {}; let strongswan = pkgs.strongswan.overrideAttrs (attrs: { buildInputs = attrs.buildInputs ++ [ networkmanager ]; configureFlags = attrs.configureFlags ++ [ "--enable-nm" ]; }); in pkgs.networkmanager_strongswan.overrideAttrs (attrs: { configureFlags = [ "--with-charon=${strongswan}/libexec/ipsec/charon-nm" ]; })'
```
This is untested, but the revised config would be like:
```
networking.networkmanager = {
  enable = true;
  packages = with pkgs; let
    strongswan = strongswan.overrideAttrs (attrs: {
      buildInputs = attrs.buildInputs ++ [ networkmanager ];
      configureFlags = attrs.configureFlags ++ [ "--enable-nm" ];
    });
  in [
    (networkmanager_strongswan.overrideAttrs (attrs: {
      configureFlags = [ "--with-charon=${strongswan}/libexec/ipsec/charon-nm" ];
    }))
  ];
};
```
Does that work for you?
