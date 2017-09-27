From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.networkmanager_strongswan does not work with NetworkManager
Date: Wed, 27 Sep 2017 23:05:46 +0000
Message-ID: <29873.c332680320@nixpkgs.nixlore.dev>
In-Reply-To: <29873@nixpkgs.nixlore.dev>
References: <29873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29873#issuecomment-332680320
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a strongswan connection to test, but can you try something like this?

```
networking.networkmanager = {
  enable = true;
  packages = [ (pkgs.networkmanager_strongswan.overrideAttrs
                 (attrs: { configureFlags = [ "--enable-nm" ]; })) ];
}
```

If that works, maybe you can add it to this file and make a PR? https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/networking/network-manager/strongswan.nix
