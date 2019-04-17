From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] journalwatch: fix broken package, general maintenance
Date: Wed, 17 Apr 2019 20:52:23 +0000
Message-ID: <59424.rc276428989@nixpkgs.nixlore.dev>
In-Reply-To: <59424.rc275157588@nixpkgs.nixlore.dev>
References: <59424@nixpkgs.nixlore.dev> <59424.rc275157588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59424#discussion_r276428989
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/journalwatch.nix b/nixos/modules/services/logging/journalwatch.nix
> @@ -43,6 +56,15 @@ in {
>          '';
>        };
>  
> +      package = mkOption {

I see; a working way to override the single pkgs.journalwatch with another version would indeed be enough and make this option unnecessary. Already did some research in that direction in the past, but never got it to work.

Could someone please give me a hand and tell me what I'm doing wrong here? All examples other than #55366 that I found only did add new packages or a full package set, but did not *replace* an existing package.

```nix
let
  mypkgsSource = builtins.fetchGit {
    # Descriptive name to make the store path easier to identify
    name = "florianjacob-nixpkgs";
    url = https://github.com/florianjacob/nixpkgs/;
    ref = "journalwatch";
    rev = "60b9e339059e72d6ac3469509c41dacca57b2979";
  };
  mypkgs = import mypkgsSource {
    # does not help either
    # config = removeAttrs config.nixpkgs.config [ "packageOverrides" ];
  };
in
{
  # does not make a difference
  # nixpkgs.config.packageOverrides = pkgs: {
  #   # python3.pkgs.journalwatch = mypkgs.python3.pkgs.journalwatch;
  # };
  nixpkgs.overlays = [ (self: super: {
    python3.pkgs.journalwatch = mypkgs.python3.pkgs.journalwatch;
    # same error
    # python3Packages.journalwatch = mypkgs.python3Packages.journalwatch;
  }) ];

  # works fine:
  # services.journalwatch = {
  #   enable = true;
  #   package = mypkgs.python3Packages.journalwatch;
  # };
};
```

leads to

```
error: attribute 'buildPythonApplication' missing, at /nix/store/ai3gypqdhy8as9pik587cf7yx35546m2-nixos-19.03.172138.5c52b25283a/nixos/pkgs/development/tools/build-managers/meson/default.nix:3:1
```
