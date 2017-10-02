From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.networkmanager_strongswan does not work with NetworkManager
Date: Mon, 02 Oct 2017 22:05:47 +0000
Message-ID: <29873.c333678859@nixpkgs.nixlore.dev>
In-Reply-To: <29873@nixpkgs.nixlore.dev>
References: <29873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29873#issuecomment-333678859
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wucke13 @globin I don't know how to explain it but I can get rid of the infinite recursion by getting rid of `with pkgs;`:

```
networking.networkmanager = {
  enable = true;
  packages = let
    strongswan = pkgs.strongswan.overrideAttrs (attrs: {
      buildInputs = attrs.buildInputs ++ [ pkgs.networkmanager ];
      configureFlags = attrs.configureFlags ++ [ "--enable-nm" ];
    }); in [
     (pkgs.networkmanager_strongswan.overrideAttrs (attrs: {
         configureFlags = [ "--with-charon=${strongswan}/libexec/ipsec/charon-nm" ];
       }))
    ];
};
```

`nixos-rebuild` is able to continue with that modification.
