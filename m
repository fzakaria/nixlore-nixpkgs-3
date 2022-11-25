From: "Fryuni" <Fryuni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Possible to exclude some package from environment.systemPackages?
Date: Fri, 25 Nov 2022 22:50:14 +0000
Message-ID: <32405.c1327920326@nixpkgs.nixlore.dev>
In-Reply-To: <32405@nixpkgs.nixlore.dev>
References: <32405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32405#issuecomment-1327920326
X-GitHub-Login: Fryuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue has become a major problem for me since some packages installed with xfce conflict with other things in my system and I can't remove them.

I have a somewhat simpler solution, what if instead of instead of trying to change how the systemPackages or default modules in particular are defined we solve this for all merged properties on module resolution.

Currently we have `lib.mkOrder` to ensure a list is merged in a particular order and `lib.mkForce` to ignore the value from any module that is not also a `lib.mkForce`. That is implemented here:
https://github.com/NixOS/nixpkgs/blob/9ecb3b8e4440db6051202d5183139c2608ea8ba4/lib/modules.nix#L726-L739

My proposal is to add a `lib.mkExcluded`, which would remove entries from the resolved list, but could still be overruled by `lib.mkForce`.

It would be simple give the power to the users to remove whatever they wanted. There is a slight inconvenience that if a user wants to add package A and remove package B it would need to be done in two separate modules:
```nix
{ pkgs, ... }:
{
  import = [ ./excludedPackages.nix ];
  environment.systemPackages = [ pkgs.A ];
}

# File: excludedPackages.nix
{ pkgs, lib, ... }:
{
  environment.systemPackages = lib.mkExcluded [ pkgs.B ];
}
```

What do you all think?

I'll make it in a fork for now since I need this functionality, but I'll if open a PR if this solution is acceptable.
