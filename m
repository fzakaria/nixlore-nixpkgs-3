From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] journalwatch: fix broken package, general maintenance
Date: Tue, 23 Apr 2019 00:58:57 +0000
Message-ID: <59424.rc277487072@nixpkgs.nixlore.dev>
In-Reply-To: <59424.rc275157588@nixpkgs.nixlore.dev>
References: <59424@nixpkgs.nixlore.dev> <59424.rc275157588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59424#discussion_r277487072
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/journalwatch.nix b/nixos/modules/services/logging/journalwatch.nix
> @@ -43,6 +56,15 @@ in {
>          '';
>        };
>  
> +      package = mkOption {

@florianjacob sorry for taking a while to get back to you on this. Here is what I used:
```
  nixpkgsFJ = builtins.fetchGit {
    # Descriptive name to make the store path easier to identify
    name = "florianjacob-nixpkgs";
    url = https://github.com/florianjacob/nixpkgs/;
    ref = "journalwatch";
    rev = "60b9e339059e72d6ac3469509c41dacca57b2979";
  };
  pkgsFJ = import nixpkgsFJ { config = {}; };
```
...
```
  nixpkgs.overlays = [
    (self: super: {
      python3 = super.python3.override {
        packageOverrides = python-self: python-super: {
          journalwatch = pkgsFJ.python3Packages.journalwatch;
        };
      };
    })
  ];
```
