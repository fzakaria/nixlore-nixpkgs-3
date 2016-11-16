From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Debug symbols not available despite following manual
Date: Wed, 16 Nov 2016 12:20:42 +0000
Message-ID: <18538.c260933031@nixpkgs.nixlore.dev>
In-Reply-To: <18538@nixpkgs.nixlore.dev>
References: <18538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18538#issuecomment-260933031
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to patch `libffi` for `NetworkManager` only, you should create your own `pkgs` version with patched `libffi`, then use `networkmanager` from it. Something like that:

``` nix
let # fix syntax highlight
  nixpkgs.config.packageOverrides = pkgs: {
    networkmanager =
        let
          pkgs-for-networkmanager = pkgs.overridePackages (oldPkgs: {
            libffi = oldPkgs.libffi.overrideAttrs (attrs: {
              separateDebugInfo = true;
            });
          });
        in pkgs-for-networkmanager.networkmanager;
  };
```
