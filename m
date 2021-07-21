From: "shadowninja55" <shadowninja55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightdm webkit greeter package request
Date: Wed, 21 Jul 2021 20:52:46 +0000
Message-ID: <81133.c884491757@nixpkgs.nixlore.dev>
In-Reply-To: <81133@nixpkgs.nixlore.dev>
References: <81133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81133#issuecomment-884491757
X-GitHub-Login: shadowninja55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have it available in my [NUR repo](https://github.com/MetaDark/nur-packages/blob/master/pkgs/applications/display-managers/lightdm-webkit2-greeter/default.nix) if you want to use it, but I don't think this will ever make it into nixpkgs unless someone decides to maintain a fork.
> 
> ```nix
> { config, pkgs, ... }:
> 
> let
>   nur = import (fetchTarball "https://github.com/nix-community/NUR/archive/master.tar.gz") {};
> in {
>   imports = [
>     nur.repos.metadark.modules.lightdm-webkit2-greeter
>   ];
> 
>   services.xserver.displayManager.lightdm = {
>     enable = true;
>     greeters.webkit2 = {
>       enable = true;
>       webkitTheme = fetchTarball {
>         url = "https://github.com/Litarvan/lightdm-webkit-theme-litarvan/releases/download/v3.0.0/lightdm-webkit-theme-litarvan-3.0.0.tar.gz";
>         sha256 = "0q0r040vxg1nl51wb3z3r0pl7ymhyhp1lbn2ggg7v3pa563m4rrv";
>       };
>     };
>   };
> }
> ```

@kira-bruneau do you have a method of contact like email, discord, irc, etc? i believe there's a bug (lightdm reports no users, tested on default, fallback, and a third party theme) from my testing that i'd like to work on patching.
